From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nlohmann_json: enable structuredAttrs
Date: Tue, 24 Nov 2026 12:04:59 +0000
Message-ID: <592542.patch.23a138a3f4c2@nixpkgs.nixlore.dev>
In-Reply-To: <592542@nixpkgs.nixlore.dev>
References: <592542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592542/commits/23a138a3f4c289d4eff68207919f8e7c015820a1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nl/nlohmann_json/package.nix b/pkgs/by-name/nl/nlohmann_json/package.nix
index 1aed180f0886..b9bfd07ee3a4 100644
--- a/pkgs/by-name/nl/nlohmann_json/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json/package.nix
@@ -57,12 +57,14 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   # skip tests that require git or modify “installed files”
-  preCheck = ''
-    checkFlagsArray+=("ARGS=-LE 'not_reproducible|git_required'")
-  '';
+  checkFlags = [
+    "ARGS=-LE 'not_reproducible|git_required'"
+  ];
 
   postInstall = "rm -rf $out/lib64";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "JSON for Modern C++";
     homepage = "https://json.nlohmann.me";
