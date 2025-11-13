From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kanata: filter versions in updateScript
Date: Thu, 13 Nov 2025 05:00:32 +0000
Message-ID: <461152.patch.5451f231c113@nixpkgs.nixlore.dev>
In-Reply-To: <461152@nixpkgs.nixlore.dev>
References: <461152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461152/commits/5451f231c1130381e197758a0feea63118482824
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kanata has pre-release versions like v1.10.0-prerelease-3[1].
updateScript used to be able to filter out those versions but this
functionality was broken by #445407.  This patch restores that
functionality.

[1]: https://github.com/jtroo/kanata/releases/tag/v1.10.0-prerelease-3
---
 pkgs/by-name/ka/kanata/update.sh | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanata/update.sh b/pkgs/by-name/ka/kanata/update.sh
index c8d67c54ffff..b8aaab495676 100644
--- a/pkgs/by-name/ka/kanata/update.sh
+++ b/pkgs/by-name/ka/kanata/update.sh
@@ -1,8 +1,9 @@
-NEW_VERSION="$(curl --silent https://api.github.com/repos/jtroo/kanata/releases/latest  ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""}  | jq '.tag_name | ltrimstr("v")' --raw-output)"
-nix-update --version="$NEW_VERSION"
+nix-update
+
+importTree="(let tree = import ./.; in if builtins.isFunction tree then tree {} else tree)"
+NEW_VERSION=$(nix-instantiate --eval -E "with $importTree; kanata.version" | tr -d '"')
 karabinerDriverCrateVersion="$(curl -L "https://raw.githubusercontent.com/jtroo/kanata/refs/tags/v$NEW_VERSION/Cargo.lock" | tomlq | jq --raw-output '.package[] | select(.name |  test("karabiner-driverkit")) |.version')"
 newKarabinerDkVersion="$(curl -L "https://crates.io/api/v1/crates/karabiner-driverkit/$karabinerDriverCrateVersion/download" | tar xzvf - --strip-components=1 -O "karabiner-driverkit-$karabinerDriverCrateVersion/c_src/Karabiner-DriverKit-VirtualHIDDevice/version.json" | jq --raw-output0 .package_version)"
-importTree="(let tree = import ./.; in if builtins.isFunction tree then tree {} else tree)"
 oldDarwinVersion=$(nix-instantiate --eval -E "with $importTree; kanata.passthru.darwinDriverVersion" | tr -d '"')
 nixFile=$(nix-instantiate --eval --strict -A "kanata.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
 sed -i "$nixFile" -re "s|\"$oldDarwinVersion\"|\"$newKarabinerDkVersion\"|"
