From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvnd: fix darwin build
Date: Thu, 03 Dec 2026 16:12:13 +0000
Message-ID: <597102.patch.02bbbd308186@nixpkgs.nixlore.dev>
In-Reply-To: <597102@nixpkgs.nixlore.dev>
References: <597102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597102/commits/02bbbd308186e67f653df438bf12749f6f59233b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 0e2795e8af84c2b27610ed4a4919ed8e02a925e9)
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
