From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkmake: 0.2.2 -> 0.3.1
Date: Sat, 10 Jan 2026 04:08:30 +0000
Message-ID: <478628.patch.5317c96a13fa@nixpkgs.nixlore.dev>
In-Reply-To: <478628@nixpkgs.nixlore.dev>
References: <478628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478628/commits/5317c96a13fa781bb64e361e000706a8c17da595
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog at https://github.com/checkmake/checkmake/blob/HEAD/CHANGELOG.md.
---
 pkgs/by-name/ch/checkmake/package.nix | 29 +++++++++++++++------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ch/checkmake/package.nix b/pkgs/by-name/ch/checkmake/package.nix
index dd8091f3ba44..af78a16cbd7d 100644
--- a/pkgs/by-name/ch/checkmake/package.nix
+++ b/pkgs/by-name/ch/checkmake/package.nix
@@ -3,22 +3,23 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
   pandoc,
   go,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "checkmake";
-  version = "0.2.2";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
-    owner = "mrtazz";
+    owner = "checkmake";
     repo = "checkmake";
-    tag = version;
-    hash = "sha256-Ql8XSQA/w7wT9GbmYOM2vG15GVqj9LxOGIu8Wqp9Wao=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W+4bKERQL4nsPxrcCP19uYAwSw+tK9mAQp/fufzYcYg=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-Iv3MFhHnwDLIuUH7G6NYyQUSAaivBYqYDWephHnBIho=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -28,12 +29,14 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=main.version=${version}"
+    "-X=main.version=${finalAttrs.version}"
     "-X=main.buildTime=1970-01-01T00:00:00Z"
     "-X=main.builder=nixpkgs"
     "-X=main.goversion=go${go.version}"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   postPatch = ''
     substituteInPlace man/man1/checkmake.1.md \
       --replace REPLACE_DATE 1970-01-01T00:00:00Z
@@ -48,14 +51,14 @@ buildGoModule rec {
   '';
 
   meta = {
-    description = "Experimental tool for linting and checking Makefiles";
+    description = "Linter and analyzer for Makefiles";
     mainProgram = "checkmake";
-    homepage = "https://github.com/mrtazz/checkmake";
-    changelog = "https://github.com/mrtazz/checkmake/releases/tag/${src.rev}";
+    homepage = "https://github.com/checkmake/checkmake";
+    changelog = "https://github.com/checkmake/checkmake/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     longDescription = ''
-      checkmake is an experimental tool for linting and checking
-      Makefiles. It may not do what you want it to.
+      checkmake is a linter for Makefiles. It scans Makefiles for potential issues based on configurable rules.
     '';
+    maintainers = with lib.maintainers; [ lafrenierejm ];
   };
-}
+})
