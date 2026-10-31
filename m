From: "Allsimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jol: build with full jdk
Date: Sat, 31 Oct 2026 22:34:13 +0000
Message-ID: <581566.patch.b7d2c49b07ef@nixpkgs.nixlore.dev>
In-Reply-To: <581566@nixpkgs.nixlore.dev>
References: <581566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581566/commits/b7d2c49b07effa5a36bc00fdca72fed622b9f19c
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GraphLayoutImageTests need AWT, which is missing from jdk_headless,
the default mvnJdk since maven.buildMavenPackage switched to maven's jdk.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/jo/jol/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
index b7ed9f05dd59..af923c8732d5 100644
--- a/pkgs/by-name/jo/jol/package.nix
+++ b/pkgs/by-name/jo/jol/package.nix
@@ -2,6 +2,7 @@
   maven,
   lib,
   fetchFromGitHub,
+  jdk,
   jre_minimal,
   makeWrapper,
   nix-update-script,
@@ -19,6 +20,9 @@ maven.buildMavenPackage (finalAttrs: {
 
   mvnHash = "sha256-kcur8Va+krmZ99RJ8UJWl7/1YiiitaXvjwyDq5II7Wc=";
 
+  # GraphLayoutImageTests need AWT, missing from maven's default jdk_headless
+  mvnJdk = jdk;
+
   nativeBuildInputs = [ makeWrapper ];
 
   postPatch = ''
