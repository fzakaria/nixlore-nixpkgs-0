From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvnd: fix darwin build
Date: Thu, 12 Nov 2026 21:23:25 +0000
Message-ID: <587381.patch.0e2795e8af84@nixpkgs.nixlore.dev>
In-Reply-To: <587381@nixpkgs.nixlore.dev>
References: <587381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587381/commits/0e2795e8af84c2b27610ed4a4919ed8e02a925e9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mv/mvnd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
index 3f667a245341..20ef5025f325 100644
--- a/pkgs/by-name/mv/mvnd/package.nix
+++ b/pkgs/by-name/mv/mvnd/package.nix
@@ -39,6 +39,10 @@ maven.buildMavenPackage (finalAttrs: {
     makeWrapper
   ];
 
+  # native-image links against zlib, which graalvm propagates; it only reaches the linker as a host input
+  # (see `buildGraalvmNativeImage`)
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ graalvmPackages.graalvm-ce ];
+
   mvnDepsParameters = finalAttrs.mvnParameters;
   mvnParameters = lib.concatStringsSep " " (
     [
