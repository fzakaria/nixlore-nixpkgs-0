From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Sat, 13 Jun 2026 19:57:59 +0000
Message-ID: <529621.c4699623896@nixpkgs.nixlore.dev>
In-Reply-To: <529621@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#issuecomment-4699623896
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I dropped commit c8cccbad788c1bd01828361526abfe120c2a6807 (*nixos/gitea-actions-runner: nudge users with `forgejo-runner` to `nixos/forgejo-runner`*) to keep the PR slightly more focused. We can add such nudge, similar to what we did in #287856 after #248310, in a follow-up PR.
- I removed the additions to `ci/OWNERS`, as they are no longer needed since #499596.
- I rewrote `cfg.instances.<name>.token` and `cfg.instances.<name>.tokenFile` to be more of a step-by-step migration guide. `nixos/gitea-actions-runner` instances that previously used the no longer supported registration token don't need to be re-registered.
- I slightly rephrased the "exactly one of `token` or `token_url`" assertion to include the full option name instead of `cfg` in hopes this confuses users slightly less.
- Rebased onto `master`.

Full git range-diff
```shellSession
$ git range-diff master c8cccbad788c1bd01828361526abfe120c2a6807 aa5bcf6a109d70f6e56364a2f36a4f4a8e0ad331
```
```diff
1:  03bc79224f81 ! 1:  8f77e07e3b61 nixos/forgejo-runner: init
    @@ Metadata
      ## Commit message ##
         nixos/forgejo-runner: init
     
    - ## ci/OWNERS ##
    -@@ ci/OWNERS: pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
    - /pkgs/applications/networking/cluster/terraform-providers @zowoq
    - 
    - # Forgejo
    --nixos/modules/services/misc/forgejo.* @adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel
    --pkgs/by-name/fo/forgejo/              @adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel
    --nixos/tests/forgejo.nix               @adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel
    -+nixos/modules/services/misc/forgejo.*                            @adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel
    -+pkgs/by-name/fo/forgejo/                                         @adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel
    -+nixos/tests/forgejo.nix                                          @adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel
    -+nixos/modules/services/continuous-integration/forgejo-runner.nix @adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel
    -+pkgs/by-name/fo/forgejo-runner/                                  @adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel
    - 
    - # Dotnet
    - /pkgs/build-support/dotnet                  @corngood
    -
      ## nixos/doc/manual/release-notes/rl-2611.section.md ##
     @@
      
    - - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
    + - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
      
     +- [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
     +
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +          }:
     +
     +          {
    -+            imports = [
    -+              ../../misc/assertions.nix
    -+
    -+              # compat for users coming from nixos/gitea-actions-runner
    -+              (mkRemovedOptionModule [ "name" ] ''
    -+                The option `${options.name}' has been removed, because it has no longer
    -+                any effect, as runners no longer self-report their name to Forgejo.
    -+              '')
    -+              (mkRenamedOptionModule [ "url" ] [ "settings" "server" "connections" "default" "url" ])
    -+              (mkRenamedOptionModule [ "token" ] [ "settings" "server" "connections" "default" "token" ])
    -+              (mkRemovedOptionModule [ "tokenFile" ] ''
    -+                The option `${options.tokenFile}' has been renamed to
    -+                `${options.secrets}.server.connections.default.token_url'
    -+                and expects a different file structure.
    -+                Before updating your config, remove the leading `TOKEN=' in your file.
    -+              '')
    -+              (mkRenamedOptionModule [ "labels" ] [ "settings" "runner" "labels" ])
    ++            imports =
    ++              let
    ++                tokenInstructionsCommon = ''
    ++                  but additional attention is required.
     +
    -+            ];
    ++                  Assuming you are migrating from `services.gitea-actions-runner', you will need to:
    ++
    ++                   1. Find the old `.runner' file of your previously registered runner. You will need
    ++                      to extract two values from it. Given the instance name of "${name}", it should
    ++                      be able to find it at `/var/lib/gitea-runner/${name}/.runner'.
    ++
    ++                   2. Read the contents of it, for example using `cat /var/lib/gitea-runner/native/.runner'.
    ++
    ++                   3. Take note of the "uuid" and set the option `${options.settings}.server.connections.default.uuid'
    ++                      to that value. For example "c9e50be9-a7c3-4aee-ba35-624c4ff8c519".
    ++                '';
    ++              in
    ++              [
    ++                ../../misc/assertions.nix
    ++
    ++                # compat for users coming from nixos/gitea-actions-runner
    ++                (mkRenamedOptionModule [ "url" ] [ "settings" "server" "connections" "default" "url" ])
    ++                (mkRenamedOptionModule [ "labels" ] [ "settings" "runner" "labels" ])
    ++                (mkRemovedOptionModule [ "name" ] ''
    ++                  The option `${options.name}' has been removed, because it has no longer
    ++                  any effect, as runners no longer self-report their name to Forgejo.
    ++                '')
    ++                (mkRemovedOptionModule [ "token" ] ''
    ++                  The option `${options.token}' has been renamed to
    ++                  `${options.settings}.server.connections.default.token'
    ++                  ${tokenInstructionsCommon}
    ++                   4. Take note of the "token" and set the option `${options.settings}.server.connections.default.token'
    ++                      to that value. For example "6634bb58be0db23cc013a2e72dd1828ae0257cf".
    ++
    ++                   5. Rename `${options.token}' to `${options.settings}.server.connections.default.token'.
    ++                '')
    ++                (mkRemovedOptionModule [ "tokenFile" ] ''
    ++                  The option `${options.tokenFile}' has been renamed to
    ++                  `${options.secrets}.server.connections.default.token_url'
    ++                  ${tokenInstructionsCommon}
    ++                   4. Take note of the "token" and replace the contents of your existing token file with it.
    ++                      You no longer need to prefix the token with `TOKEN='. Put just the token in that file
    ++                      and nothing else.
    ++
    ++                   5. Rename `${options.tokenFile}' to `${options.secrets}.server.connections.default.token_url'.
    ++                '')
    ++              ];
     +
     +            config = {
     +              assertions = [
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +                                      that is *not* null.
     +
     +                                      Hint:
    -+                                      `cfg.secrets.server.connections.${name}.token_url' will set
    -+                                      `cfg.settings.server.connections.${name}.token_url' for you.
    ++                                      `${options.secrets}.server.connections.${name}.token_url' will set
    ++                                      `${options.settings}.settings.server.connections.${name}.token_url' for you.
     +                                    '';
     +                                  }
     +                                ];
2:  8fd5a8189ba6 = 2:  aa5bcf6a109d nixos/tests/forgejo: test `nixos/forgejo-runner`
3:  c8cccbad788c < -:  ------------ nixos/gitea-actions-runner: nudge users with `forgejo-runner` to `nixos/forgejo-runner`
```
```shellSession
$ git range-diff upstream/master aa5bcf6a109d70f6e56364a2f36a4f4a8e0ad331 d5cb8bca8f114efdbce5dac1badad8f455e0bddb
```
```
1:  8f77e07e3b61 ! 1:  08e7de45b47c nixos/forgejo-runner: init
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +                   4. Take note of the "token" and set the option `${options.settings}.server.connections.default.token'
     +                      to that value. For example "6634bb58be0db23cc013a2e72dd1828ae0257cf".
     +
    -+                   5. Rename `${options.token}' to `${options.settings}.server.connections.default.token'.
    ++                   5. Remove option `${options.token}'.
     +                '')
     +                (mkRemovedOptionModule [ "tokenFile" ] ''
     +                  The option `${options.tokenFile}' has been renamed to
2:  aa5bcf6a109d = 2:  d5cb8bca8f11 nixos/tests/forgejo: test `nixos/forgejo-runner`
```
