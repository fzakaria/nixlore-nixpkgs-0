From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kanata: let updateScript be able to change cargoHash again
Date: Thu, 13 Nov 2025 05:00:31 +0000
Message-ID: <461152.patch.cea002bec979@nixpkgs.nixlore.dev>
In-Reply-To: <461152@nixpkgs.nixlore.dev>
References: <461152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461152/commits/cea002bec97926ae8bd68b38056e690869e7217f
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This functionality was broken by #445407.  This patch restores it.
---
 pkgs/by-name/ka/kanata/package.nix | 4 ++--
 pkgs/by-name/ka/kanata/update.sh   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index ce313daaddf3..e7fbd0b14f55 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -6,7 +6,7 @@
   karabiner-dk,
   fetchFromGitHub,
   versionCheckHook,
-  common-updater-scripts,
+  nix-update,
   yq,
   curl,
   jq,
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         gnused
         yq
         jq
-        common-updater-scripts
+        nix-update
       ];
       text = builtins.readFile ./update.sh;
     });
diff --git a/pkgs/by-name/ka/kanata/update.sh b/pkgs/by-name/ka/kanata/update.sh
index bc78070bb66b..c8d67c54ffff 100644
--- a/pkgs/by-name/ka/kanata/update.sh
+++ b/pkgs/by-name/ka/kanata/update.sh
@@ -1,5 +1,5 @@
 NEW_VERSION="$(curl --silent https://api.github.com/repos/jtroo/kanata/releases/latest  ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""}  | jq '.tag_name | ltrimstr("v")' --raw-output)"
-update-source-version "kanata" "$NEW_VERSION" --ignore-same-version
+nix-update --version="$NEW_VERSION"
 karabinerDriverCrateVersion="$(curl -L "https://raw.githubusercontent.com/jtroo/kanata/refs/tags/v$NEW_VERSION/Cargo.lock" | tomlq | jq --raw-output '.package[] | select(.name |  test("karabiner-driverkit")) |.version')"
 newKarabinerDkVersion="$(curl -L "https://crates.io/api/v1/crates/karabiner-driverkit/$karabinerDriverCrateVersion/download" | tar xzvf - --strip-components=1 -O "karabiner-driverkit-$karabinerDriverCrateVersion/c_src/Karabiner-DriverKit-VirtualHIDDevice/version.json" | jq --raw-output0 .package_version)"
 importTree="(let tree = import ./.; in if builtins.isFunction tree then tree {} else tree)"
