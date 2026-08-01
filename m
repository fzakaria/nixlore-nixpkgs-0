From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flclash: fix librust_api.so not found at runtime
Date: Sat, 01 Aug 2026 12:25:02 +0000
Message-ID: <548071.patch.f4387bad1208@nixpkgs.nixlore.dev>
In-Reply-To: <548071@nixpkgs.nixlore.dev>
References: <548071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548071/commits/f4387bad1208b732ce2425a10f5b3a3c435794f2
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index 941a0a6989a8..ccf143d45c1f 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -96,6 +96,10 @@ flutter344.buildFlutterApplication {
 
   flutterBuildFlags = [ "--dart-define=APP_ENV=stable" ];
 
+  # RustLib.init() loads librust_api.so with dlopen(), which ignores
+  # RUNPATH and only consults LD_LIBRARY_PATH
+  extraWrapProgramArgs = "--prefix LD_LIBRARY_PATH : $out/app/flclash/lib";
+
   desktopItems = [
     (makeDesktopItem {
       name = "flclash";
