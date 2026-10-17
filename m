From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma-bot: split into library and application
Date: Sat, 17 Oct 2026 10:55:49 +0000
Message-ID: <575211.patch.971d5a60aa65@nixpkgs.nixlore.dev>
In-Reply-To: <575211@nixpkgs.nixlore.dev>
References: <575211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575211/commits/971d5a60aa65c344f8d53fa8a1c8e9bef833883e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/pleroma-bot/package.nix | 1 +
 pkgs/top-level/all-packages.nix         | 2 --
 pkgs/top-level/python-packages.nix      | 2 ++
 3 files changed, 3 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pl/pleroma-bot/package.nix

diff --git a/pkgs/by-name/pl/pleroma-bot/package.nix b/pkgs/by-name/pl/pleroma-bot/package.nix
new file mode 100644
index 000000000000..fc398d29518d
--- /dev/null
+++ b/pkgs/by-name/pl/pleroma-bot/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.pleroma-bot
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68f34679fd32..5696b74c4b32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8831,8 +8831,6 @@ with pkgs;
 
   pinegrow6 = pinegrow.override { pinegrowVersion = "6"; };
 
-  pleroma-bot = python3Packages.callPackage ../development/python-modules/pleroma-bot { };
-
   pnglatex = with python3Packages; toPythonApplication pnglatex;
 
   polybarFull = polybar.override {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e9bf9956516..f8ceaba1f337 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13760,6 +13760,8 @@ self: super: with self; {
 
   playwrightcapture = callPackage ../development/python-modules/playwrightcapture { };
 
+  pleroma-bot = callPackage ../development/python-modules/pleroma-bot { };
+
   plexapi = callPackage ../development/python-modules/plexapi { };
 
   plexauth = callPackage ../development/python-modules/plexauth { };
