From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-diceware: 0.5.8 -> 0.5.10
Date: Tue, 19 May 2026 19:01:45 +0000
Message-ID: <522029.patch.033195304cc3@nixpkgs.nixlore.dev>
In-Reply-To: <522029@nixpkgs.nixlore.dev>
References: <522029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522029/commits/033195304cc3d103cdd2490d216f7d91bd111536
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-diceware/package.nix | 27 ++++++++++++----------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-diceware/package.nix b/pkgs/by-name/ru/rusty-diceware/package.nix
index 4d45d39936f2..dd4157971621 100644
--- a/pkgs/by-name/ru/rusty-diceware/package.nix
+++ b/pkgs/by-name/ru/rusty-diceware/package.nix
@@ -1,30 +1,33 @@
 {
-  fetchFromGitLab,
   lib,
   rustPlatform,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusty-diceware";
-  version = "0.5.8";
+  version = "0.5.10";
 
-  src = fetchFromGitLab {
-    owner = "yuvallanger";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "kakafarm";
     repo = "rusty-diceware";
-    rev = "diceware-v${finalAttrs.version}";
-    hash = "sha256-GDWvHHl4EztTaR0jI4XL1I9qE2KSL+q9C8IvLWQF4Ys=";
+    rev = "53975f17f5f575720d724035bd715dd2dd75986d";
+    hash = "sha256-uSbJFZ0wqo1RbRP9BWiT4cDg9CV/aSYz432a/qUk7qw=";
   };
 
-  cargoHash = "sha256-f+jvrokt5kuHYKKfluu4OvI7dzp9rFPlTo4KC4jKb0o=";
-
-  doCheck = true;
+  cargoHash = "sha256-TCNHtDz7dgUx5lBwwIs67mnQcAZ5Xknc6otpl8zRaVc=";
 
   meta = {
     description = "Commandline diceware, with or without dice, written in Rustlang";
-    homepage = "https://gitlab.com/yuvallanger/rusty-diceware";
-    changelog = "https://gitlab.com/yuvallanger/rusty-diceware/-/blob/v${finalAttrs.version}/CHANGELOG.md?ref_type=heads";
+    homepage = "https://codeberg.org/kakafarm/rusty-diceware";
+    changelog = "https://codeberg.org/kakafarm/rusty-diceware/src/branch/master/CHANGELOG.md";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ cherrykitten ];
+    maintainers = with lib.maintainers; [
+      cherrykitten
+      kybe236
+    ];
     mainProgram = "diceware";
   };
 })
