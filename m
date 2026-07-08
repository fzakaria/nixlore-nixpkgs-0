From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: 6.5.0 -> 6.5.1
Date: Wed, 08 Jul 2026 07:32:11 +0000
Message-ID: <539399.rc3542065703@nixpkgs.nixlore.dev>
In-Reply-To: <539399.patch.49530795fcb6@nixpkgs.nixlore.dev>
References: <539399@nixpkgs.nixlore.dev> <539399.patch.49530795fcb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539399#discussion_r3542065703
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
> @@ -31,15 +35,52 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      fi
> +
> +      sri_hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")
> +      update-source-version proton-vpn "$version" "$sri_hash" \
> +        --system=aarch64-darwin \
> +        --file=./pkgs/by-name/pr/proton-vpn/darwin.nix
> +    '';
> +  });

A little shorter and more common version of this


```suggestion
  passthru.updateScript = writeShellScript "proton-vpn-update-script" ''
    set -euo pipefail
    export PATH="${
      lib.makeBinPath [
        curl
        xmlstarlet
        common-updater-scripts
        coreutils
      ]
    }"

    xml=$(curl -s "https://protonvpn.com/download/macos/updates/v5/sparkle.xml")

    version=$(echo "$xml" | xmlstarlet sel -t -v '//enclosure/@sparkle:shortVersionString' | head -1)

    update-source-version proton-vpn "$version" --file=./pkgs/by-name/pr/proton-vpn/darwin.nix
  '';
```
