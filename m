From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maa-cli: 0.5.9 -> 0.7.7
Date: Sun, 18 Oct 2026 22:29:05 +0000
Message-ID: <575768.patch.48ef103e2c0f@nixpkgs.nixlore.dev>
In-Reply-To: <575768@nixpkgs.nixlore.dev>
References: <575768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575768/commits/48ef103e2c0f0e76d9599d24b864d808b23c4d37
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide Git during checks for the local resource repository regression test.

https://github.com/MaaAssistantArknights/maa-cli/blob/v0.7.7/CHANGELOG.md#release-077

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ma/maa-cli/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/maa-cli/package.nix b/pkgs/by-name/ma/maa-cli/package.nix
index a7840ef67d0a..ddd5a51b27e4 100644
--- a/pkgs/by-name/ma/maa-cli/package.nix
+++ b/pkgs/by-name/ma/maa-cli/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "maa-cli";
-  version = "0.5.9";
+  version = "0.7.7";
 
   src = fetchFromGitHub {
     owner = "MaaAssistantArknights";
     repo = "maa-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TLm8B1cQ00l9aRADYU3Qv7nA04kDaxsXX86qvsTRWwk=";
+    hash = "sha256-mV9RBqNyM8VD2b8k31d+Rydl8RxixM8DPhLUu61Tqx4=";
   };
 
   nativeBuildInputs = [
@@ -31,11 +31,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
+  nativeCheckInputs = [ git ];
+
   # https://github.com/MaaAssistantArknights/maa-cli/pull/126
   buildNoDefaultFeatures = true;
   buildFeatures = [ "git2" ];
 
-  cargoHash = "sha256-pJlTcxF6nzV4HfMTs/gAzSUubDy2UlhzEIVeSWs6uX0=";
+  cargoHash = "sha256-8jURI0gZej9uemgRiNALlOSV2dwc71LT8S+0lQNTmV8=";
 
   # maa-cli would only search libMaaCore.so and resources in itself's path
   # https://github.com/MaaAssistantArknights/maa-cli/issues/67
