From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinact: 4.1.1 -> 5.0.0
Date: Sat, 26 Sep 2026 21:35:53 +0000
Message-ID: <567248.patch.32152f7bdce8@nixpkgs.nixlore.dev>
In-Reply-To: <567248@nixpkgs.nixlore.dev>
References: <567248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567248/commits/32152f7bdce8c3efd581b490d49bee1f2ed3b2b0
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updates the package's Go to 1.27 and adds required justification comment
- Sets `__structuredAttrs`

Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
---
 pkgs/by-name/pi/pinact/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index 70f6ef431663..b8c8013a1dc1 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo127Module,
   installShellFiles,
   versionCheckHook,
   nix-update-script,
@@ -11,18 +11,20 @@
 let
   mainProgram = "pinact";
 in
-buildGoModule (finalAttrs: {
+# go.mod for this package regularly requires a newer version than buildGoModule uses. See https://github.com/NixOS/nixpkgs/pull/472064 for details.
+buildGo127Module (finalAttrs: {
   pname = "pinact";
-  version = "4.1.1";
+  version = "5.0.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "pinact";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GiwAbVKpVczugr9oIH+afV4ozlepSyyYDivJpwlJHGc=";
+    hash = "sha256-VmLQmZDFBweh8O6VHcDQsAc6Ojcriw0oQymO6SkAVpU=";
   };
 
-  vendorHash = "sha256-8bA0AEOHaOWynIyvtqI/Gr68UFuVwkZvXwWEdabyJNE=";
+  vendorHash = "sha256-mAlwYacDZruLw9hMr77z6MYNPME+iPntJROK6Yd84uI=";
 
   env.CGO_ENABLED = 0;
 
