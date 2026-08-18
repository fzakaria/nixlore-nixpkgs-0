From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] devolo-cockpit: address review feedback
Date: Tue, 18 Aug 2026 23:19:46 +0000
Message-ID: <554109.patch.b084fbc9092a@nixpkgs.nixlore.dev>
In-Reply-To: <554109@nixpkgs.nixlore.dev>
References: <554109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554109/commits/b084fbc9092af6915e9c225fca2377a45f6a5968
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 --
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/tests/devolo-cockpit.nix                    | 2 +-
 pkgs/by-name/de/devolo-cockpit/package.nix        | 2 +-
 pkgs/by-name/de/devolo-cockpit/update.sh          | 8 ++++----
 5 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 173c24778b15..3f48d6958826 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -143,8 +143,6 @@
 
 - [MinusPod](https://github.com/ttlequals0/MinusPod), a self-hosted server that removes ads from podcasts before you ever hit play. Available as [services.minuspod](#opt-services.minuspod.enable).
 
-- [devolo Cockpit](https://www.devolo.global/support/downloads/download/devolo-cockpit), a configuration utility and background network service daemon for devolo dLAN/Magic powerline devices. Available as [services.devolo-cockpit](#opt-services.devolo-cockpit.enable).
-
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
 
 - [P2Pool](https://github.com/SChernykh/p2pool), a decentralized mining pool for Monero. Available as [services.p2pool](#opt-services.p2pool.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..6ac035e912c9 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [devolo Cockpit](https://www.devolo.global/support/downloads/download/devolo-cockpit), a configuration utility and background network service daemon for devolo dLAN/Magic powerline devices. Available as [services.devolo-cockpit](#opt-services.devolo-cockpit.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/tests/devolo-cockpit.nix b/nixos/tests/devolo-cockpit.nix
index 7599d85dfbc7..2f04d21d6e87 100644
--- a/nixos/tests/devolo-cockpit.nix
+++ b/nixos/tests/devolo-cockpit.nix
@@ -24,7 +24,7 @@
     machine.wait_for_x()
 
     # Test that devolo-cockpit starts in the user desktop session
-    machine.succeed("su - alice -c 'devolo-cockpit' >&2 &")
+    machine.succeed("su - alice -c 'DISPLAY=:0 devolo-cockpit' >&2 &")
     machine.wait_until_succeeds("pgrep dlancockpit")
   '';
 }
diff --git a/pkgs/by-name/de/devolo-cockpit/package.nix b/pkgs/by-name/de/devolo-cockpit/package.nix
index c6d488cc7c6b..075b28647c15 100644
--- a/pkgs/by-name/de/devolo-cockpit/package.nix
+++ b/pkgs/by-name/de/devolo-cockpit/package.nix
@@ -84,7 +84,7 @@ let
           unzip $src
           tail -n +$(( $(grep -a -m1 -n "HERE_BE_DRAG[O]NS" devolo-cockpit-v*.run | cut -d: -f1) + 1 )) devolo-cockpit-v*.run | tar -x
           for deb in *_${arch}.deb; do dpkg -x "$deb" $out; done
-          cp -r $out/usr/* $out/
+          cp -a $out/usr/* $out/
           rm -rf $out/etc $out/usr $out/var
           substituteInPlace $out/opt/devolo/dlancockpit/bin/dlancockpit-run.sh \
             --replace-fail '.appdata/' '$HOME/.appdata/' \
diff --git a/pkgs/by-name/de/devolo-cockpit/update.sh b/pkgs/by-name/de/devolo-cockpit/update.sh
index a40ed0ad5558..ef173ab09559 100755
--- a/pkgs/by-name/de/devolo-cockpit/update.sh
+++ b/pkgs/by-name/de/devolo-cockpit/update.sh
@@ -9,12 +9,12 @@ HTML="$(curl -sS https://www.devolo.com/en/software-downloads/cockpit)"
 LINUX_URL="$(echo "$HTML" | grep -o 'https://[^"]*devolo-cockpit[^"]*\.zip' | head -n1 | sed -E 's|https://[^/]+|https://www.devolo.de|; s|\?.*||')"
 DARWIN_URL="$(echo "$HTML" | grep -o 'https://[^"]*devolo-cockpit[^"]*\.dmg' | head -n1 | sed -E 's|https://[^/]+|https://www.devolo.de|; s|\?.*||')"
 
-LATEST_VERSION="$(echo "$LINUX_URL" | sed -E 's/.*devolo-cockpit-v([0-9-]+?)(-linux)?\.zip/\1/' | tr '-' '.')"
-CURRENT_VERSION="$(nix eval -f "$PACKAGE_DIR/sources.nix" --raw version || :)"
+LATEST_VERSION="$(echo "$LINUX_URL" | sed -E 's/.*devolo-cockpit-v([0-9]+(-[0-9]+)*)(-linux)?\.zip/\1/' | tr '-' '.')"
+CURRENT_VERSION="$(nix --extra-experimental-features nix-command eval -f "$PACKAGE_DIR/sources.nix" --raw version || :)"
 
 if [[ "$CURRENT_VERSION" != "$LATEST_VERSION" ]] || [[ "${1:-}" == "--force" ]]; then
-  LINUX_HASH="$(nix store prefetch-file --json "$LINUX_URL" | jq -r .hash)"
-  DARWIN_HASH="$(nix store prefetch-file --json "$DARWIN_URL" | jq -r .hash)"
+  LINUX_HASH="$(nix --extra-experimental-features nix-command store prefetch-file --json "$LINUX_URL" | jq -r .hash)"
+  DARWIN_HASH="$(nix --extra-experimental-features nix-command store prefetch-file --json "$DARWIN_URL" | jq -r .hash)"
 
   cat <<EOF > "$PACKAGE_DIR/sources.nix"
 {
