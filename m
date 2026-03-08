From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] csvlens: 0.13.0 -> 0.15.1
Date: Sun, 08 Mar 2026 11:52:16 +0000
Message-ID: <497879.patch.dbb012d176aa@nixpkgs.nixlore.dev>
In-Reply-To: <497879@nixpkgs.nixlore.dev>
References: <497879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497879/commits/dbb012d176aa4a60f5a8233e4fb90f2b30b50911
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvlens/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csvlens/package.nix b/pkgs/by-name/cs/csvlens/package.nix
index 17e4bc905ecc..f456468c014e 100644
--- a/pkgs/by-name/cs/csvlens/package.nix
+++ b/pkgs/by-name/cs/csvlens/package.nix
@@ -6,16 +6,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "csvlens";
-  version = "0.13.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "YS-L";
     repo = "csvlens";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8NEZH+a1HBQ7lVcJlIEaeDjFU8c+4Zm6JOe0IiK0nIU=";
+    hash = "sha256-nXrgQRjQkAnSP/knIG4oemwle4U0SvaefMIfBfRDcc8=";
   };
 
-  cargoHash = "sha256-ro+vlkuX2eZ6Sh8uW/0ZZJnl8YqW7Yij+6xneQMDpEQ=";
+  # skips app::tests::test_copy_selection_crlf
+  # needed due https://github.com/YS-L/csvlens/issues/158
+  CI = "true";
+
+  cargoHash = "sha256-925xfgN9Y28CDSr0yZP+WcpeWK452pUrqqL0nYIYlwE=";
 
   meta = {
     description = "Command line csv viewer";
