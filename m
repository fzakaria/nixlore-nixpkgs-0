From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stylelint: 17.14.1 -> 17.16.0
Date: Sat, 31 Oct 2026 20:35:23 +0000
Message-ID: <581523.patch.6e8bcaa95a34@nixpkgs.nixlore.dev>
In-Reply-To: <581523@nixpkgs.nixlore.dev>
References: <581523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581523/commits/6e8bcaa95a349f8f81fcfea74403acf0371a1dc4
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stylelint/stylelint/blob/17.16.0/CHANGELOG.md

Pass --legacy-peer-deps to npm: the lockfile now contains typescript 7,
which conflicts with the typescript peer dependency range of
@typescript-eslint/utils (a dev dependency) and made `npm ci` try to
reach the registry in the sandbox.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/st/stylelint/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
index 4126d2760865..64581c29917c 100644
--- a/pkgs/by-name/st/stylelint/package.nix
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -6,16 +6,18 @@
 }:
 buildNpmPackage rec {
   pname = "stylelint";
-  version = "17.14.1";
+  version = "17.16.0";
 
   src = fetchFromGitHub {
     owner = "stylelint";
     repo = "stylelint";
     tag = version;
-    hash = "sha256-r0a+Ls8Q0t7diKeUh3DNgXn5EaXGStyd4BMXIyu0Pv4=";
+    hash = "sha256-PKOmPhDQpY63//gVLjt81Zvb9aNKW63l7dyTYfq5xQc=";
   };
 
-  npmDepsHash = "sha256-Smf0Je1eruumDrKGMRBY515H6xsRFuFuRXMXgCQ4f+k=";
+  npmDepsHash = "sha256-6QXOKwMxXy5+ncl0R3ATFmo59974Wc+ZU4mvr1DIO1g=";
+
+  npmFlags = [ "--legacy-peer-deps" ];
 
   dontNpmBuild = true;
 
