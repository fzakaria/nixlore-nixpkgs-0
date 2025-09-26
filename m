From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Fri, 26 Sep 2025 17:54:24 +0000
Message-ID: <445407.rc2383097788@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.8dfe5d494eb0@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.8dfe5d494eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2383097788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/update.sh b/pkgs/by-name/ka/kanata/update.sh
> @@ -0,0 +1,8 @@
> +NEW_VERSION="$(curl --silent https://api.github.com/repos/jtroo/kanata/releases/latest | jq '.tag_name | ltrimstr("v")' --raw-output)"
> +update-source-version "kanata" "$NEW_VERSION" --ignore-same-version
> +karabinerDriverCrateVersion="$(curl -L https://raw.githubusercontent.com/jtroo/kanata/refs/tags/v$NEW_VERSION/Cargo.lock | tomlq | jq --raw-output '.package[] | select(.name |  test("karabiner-driverkit")) |.version')"
> +newKarabinerDkVersion="$(curl -L https://crates.io/api/v1/crates/karabiner-driverkit/$karabinerDriverCrateVersion/download | tar xzvf - --strip-components=1 -O karabiner-driverkit-$karabinerDriverCrateVersion/c_src/Karabiner-DriverKit-VirtualHIDDevice/version.json | jq --raw-output0 .package_version)"
> +importTree="(let tree = import ./.; in if builtins.isFunction tree then tree {} else tree)"
> +oldDarwinVersion=$(nix-instantiate --eval -E "with $importTree; kanata.darwinDriverVersion" | tr -d '"')
> +nixFile=$(nix-instantiate --eval --strict -A "kanata.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
> +sed -i.cmp "$nixFile" -re "s|\"$oldDarwinVersion\"|\"$newKarabinerDkVersion\"|"

```suggestion
sed -i "$nixFile" -re "s|\"$oldDarwinVersion\"|\"$newKarabinerDkVersion\"|"
```
lets not leave old versions around
