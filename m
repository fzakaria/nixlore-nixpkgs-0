From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rep-grep: 0-unstable-2024-02-06 -> 0.0.8
Date: Mon, 30 Mar 2026 16:51:13 +0000
Message-ID: <505049.patch.4007f7c86114@nixpkgs.nixlore.dev>
In-Reply-To: <505049@nixpkgs.nixlore.dev>
References: <505049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505049/commits/4007f7c86114428e7a1d738cbbe33965553e7145
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rep-grep/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/rep-grep/package.nix b/pkgs/by-name/re/rep-grep/package.nix
index ce66bb6b3bd2..cad5c9705a61 100644
--- a/pkgs/by-name/re/rep-grep/package.nix
+++ b/pkgs/by-name/re/rep-grep/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rep-grep";
-  version = "0-unstable-2024-02-06";
+  version = "0.0.8";
 
   src = fetchFromGitHub {
     owner = "robenkleene";
     repo = "rep-grep";
-    rev = "10510d47e392cb9d30a861c69f702fd194b3fa88";
-    hash = "sha256-/dH+mNtNHaYFndVhoqmz4Sc3HeemoQt1HGD98mb9Qhw=";
+    tag = finalAttrs.version;
+    hash = "sha256-GJXpzqc9reFFyZWPsaiohFsPj3PseijSLn6Td8Ouidk=";
   };
 
-  cargoHash = "sha256-t4tfQaFq4EV4ZWeU+IestSFiSAIeVQslTZhLbpKVoO4=";
+  cargoHash = "sha256-ugQxJsu/U7O3S8SQwhGGDAdEIDesW7JbwFBkNYRe13w=";
 
   meta = {
     description = "Command-line utility that takes grep-formatted lines and performs a find-and-replace on them";
@@ -24,4 +24,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ philiptaron ];
     mainProgram = "rep";
   };
-}
+})
