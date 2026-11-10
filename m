From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-metrics: fix build with system libgit2
Date: Tue, 10 Nov 2026 00:31:12 +0000
Message-ID: <585806.patch.f8fe984391ab@nixpkgs.nixlore.dev>
In-Reply-To: <585806@nixpkgs.nixlore.dev>
References: <585806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585806/commits/f8fe984391abb06ef8f4bcf07751ab56ec786a3c
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-metrics/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-metrics/package.nix b/pkgs/by-name/gi/git-metrics/package.nix
index 66609492f41e..40c000458fba 100644
--- a/pkgs/by-name/gi/git-metrics/package.nix
+++ b/pkgs/by-name/gi/git-metrics/package.nix
@@ -4,6 +4,7 @@
   pkg-config,
   gitMinimal,
   rustPlatform,
+  libgit2,
   openssl,
   versionCheckHook,
   nix-update-script,
@@ -22,12 +23,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-7/1Jf3GJmEydTDVL3oGIKIkCHAMKJ8BE6PUmpWH0xcQ=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
+    libgit2
     openssl
   ];
 
   nativeCheckInputs = [
-    pkg-config
     gitMinimal
   ];
 
