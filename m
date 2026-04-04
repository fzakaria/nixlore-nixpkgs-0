From: "lschloetterer" <lschloetterer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: lists are not removed when no longer in configuration.nix
Date: Sat, 04 Apr 2026 19:51:14 +0000
Message-ID: <505714.c4187650983@nixpkgs.nixlore.dev>
In-Reply-To: <505714@nixpkgs.nixlore.dev>
References: <505714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505714#issuecomment-4187650983
X-GitHub-Login: lschloetterer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to work by overriding the setup service like this:
```nix
  systemd.services.pihole-ftl-setup = let
    pihole = config.services.pihole-ftl.piholePackage;
    makePayload =
      list:
      {
        inherit (list) type enabled;
        address = list.url;
        comment = list.description;
      };
    payloads = map makePayload config.services.pihole-ftl.lists;
    expectedListsJSON = builtins.toJSON payloads;
    macvendorURL = lib.strings.escapeShellArg config.services.pihole-ftl.macvendorURL;
  in
  {
    # add sysinit-reactivation.target, so that service is automatically started on nixos-rebuild switch
    requiredBy = [ "sysinit-reactivation.target" ];
    before = [ "sysinit-reactivation.target" ];
    environment = {
      EXPECTED_LISTS = expectedListsJSON;
    };
    script = lib.mkForce ''
      # Can't use -u (unset) because api.sh uses API_URL before it is set
      set -eo pipefail
      pihole="${lib.getExe pihole}"
      jq="${lib.getExe pkgs.jq}"

      ${lib.getExe pkgs.curl} --retry 3 --retry-delay 5 "${macvendorURL}" -o "${config.services.pihole-ftl.settings.files.macvendor}" || echo "Failed to download MAC database from ${macvendorURL}"

      # If the database doesn't exist, it needs to be created with gravity.sh
      if [ ! -f '${config.services.pihole-ftl.settings.files.gravity}' ]; then
        $pihole -g
        # Send SIGRTMIN to FTL, which makes it reload the database, opening the newly created one
        ${lib.getExe' pkgs.procps "kill"} -s SIGRTMIN $(systemctl show --property MainPID --value ${config.systemd.services.pihole-ftl.name})
      fi

      source ${pihole}/share/pihole/advanced/Scripts/api.sh
      source ${pihole}/share/pihole/advanced/Scripts/utils.sh

      any_failed=0
      any_changed=0

      addList() {
        local payload="$1"

        echo "Adding list: $payload"
        local result=$(PostFTLData "lists" "$payload")

        local error="$($jq '.error' <<< "$result")"
        if [[ "$error" != "null" ]]; then
            echo "Error: $error"
            any_failed=1
            return
        fi

        id="$($jq '.lists.[].id?' <<< "$result")"
        if [[ "$id" == "null" ]]; then
            any_failed=1
            error="$($jq '.processed.errors.[].error' <<< "$result")"
            echo "Error: $error"
            return
        fi

        echo "Added list ID $id: $result"
        any_changed=1
      }

      removeListsBatch() {
        local payload="$1"

        echo "Removing lists: $payload"
        local result=$(PostFTLData "lists:batchDelete" "$payload")

        local error="$($jq '.error' <<< "$result")"
        if [[ "$error" != "" ]]; then
            echo "Error: $error"
            any_failed=1
            return
        fi

        echo "Removed lists"
        any_changed=1
      }

      for i in 1 2 3; do
        (TestAPIAvailability) && break
        echo "Retrying API shortly..."
        ${lib.getExe' pkgs.coreutils "sleep"} .5s
      done;

      LoginAPI

      # get lists currently on pihole
      actualListsResponse=$(GetFTLData "lists")
      actualLists=$($jq -r '.lists | pick(.[] | .type,.enabled,.address,.comment)' <<< "$actualListsResponse")

      # get lists on pihole but not in $EXPECTED_LISTS
      listsToRemove=$($jq -c -n --argjson expected "$EXPECTED_LISTS" --argjson actual "$actualLists" '{"expected": $expected,"actual":$actual} | .actual-.expected | [.[] | .["item"] = .address] | pick(.[] | .type,.item)')
      if [[ $listsToRemove != "null" ]]; then
        removeListsBatch "$listsToRemove"
      fi

      # iterate lists in $EXPECTED_LISTS but not on pihole
      readarray -t listsToAdd < <($jq -c -n --argjson expected "$EXPECTED_LISTS" --argjson actual "$actualLists" '{"expected": $expected,"actual":$actual} | .expected-.actual | .[]')
      for i in "''${listsToAdd[@]}"; do
        addList "$i"
      done

      # Run gravity.sh to load any new lists
      if [[ $any_changed -eq 1 ]]; then
        $pihole -g
      fi
      exit $any_failed
    '';
  };
```
This runs the service on every `nixos-rebuild switch` and removes no longer present lists from pihole while only adding new lists.
But I doubt this is the optimal solution, I haven't done much with NixOS yet, there probably is a better way.
