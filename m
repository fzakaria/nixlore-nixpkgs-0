From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wfview: fix build on Qt 6.11.1
Date: Fri, 16 Oct 2026 10:55:20 +0000
Message-ID: <574798.patch.0b2ed53b3e10@nixpkgs.nixlore.dev>
In-Reply-To: <574798@nixpkgs.nixlore.dev>
References: <574798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574798/commits/0b2ed53b3e1059aa6faa76199e31c0a4faa9df46
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a44cb2f821a6bcd3bcc80f23cb96a4193fd5d2e1)
---
 pkgs/by-name/wf/wfview/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
index 80913e12940d..956e24f1e7f7 100644
--- a/pkgs/by-name/wf/wfview/package.nix
+++ b/pkgs/by-name/wf/wfview/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch2,
   eigen,
   hidapi,
   libopus,
@@ -27,6 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
     # Remove syscalls during build to make it reproducible
     # We also need to adjust some header paths for darwin
     ./remove-hard-encodings.patch
+
+    # Fix build with Qt 6.11.1, https://gitlab.com/eliggett/wfview/-/merge_requests/51
+    (fetchpatch2 {
+      url = "https://gitlab.com/Cryolitia/wfview/-/commit/b26c898c219df8935dcb85969465ed995f64d875.patch";
+      hash = "sha256-KXWz6gdaPewq+RLhhkZT3CYz6yqbVXMubAUfabhgqX0=";
+    })
   ];
 
   buildInputs = [
