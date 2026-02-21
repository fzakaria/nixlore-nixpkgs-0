From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nlohmann_json_schema_validator: build shared libraries by default
Date: Sat, 21 Feb 2026 17:45:50 +0000
Message-ID: <492826.patch.0dd22806da30@nixpkgs.nixlore.dev>
In-Reply-To: <492826@nixpkgs.nixlore.dev>
References: <492826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492826/commits/0dd22806da30afa9f6299d4844fd37bebb80c4ac
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
index f6f36f8b0497..c8f8b78d0240 100644
--- a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ nlohmann_json ];
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
   meta = {
     description = "JSON schema validator for JSON for Modern C++";
     homepage = "https://github.com/pboettch/json-schema-validator";
