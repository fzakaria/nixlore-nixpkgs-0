From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tombi: modernize
Date: Wed, 13 May 2026 16:43:07 +0000
Message-ID: <519848.patch.6ac58754dc9d@nixpkgs.nixlore.dev>
In-Reply-To: <519848@nixpkgs.nixlore.dev>
References: <519848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519848/commits/6ac58754dc9d68c6d51084b5b91f80e80cac872d
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tombi/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index 6f1fdbd3545d..5f27aa052a0e 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tombi";
   version = "1.1.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tombi-toml";
     repo = "tombi";
@@ -20,7 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Tests relies on the presence of network
   doCheck = false;
-  cargoBuildFlags = [ "--package tombi-cli" ];
+  cargoBuildFlags = [
+    "--package"
+    "tombi-cli"
+  ];
   cargoHash = "sha256-IgtFNjp8fql01KGCR6h4+QtEm3AxJxsq900ZEwhRWhg=";
 
   postPatch = ''
