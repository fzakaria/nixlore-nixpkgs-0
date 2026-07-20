From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wfview: fix build on Qt 6.11.1
Date: Mon, 20 Jul 2026 21:03:14 +0000
Message-ID: <543974.patch.a44cb2f821a6@nixpkgs.nixlore.dev>
In-Reply-To: <543974@nixpkgs.nixlore.dev>
References: <543974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543974/commits/a44cb2f821a6bcd3bcc80f23cb96a4193fd5d2e1
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wf/wfview/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
index b91f96e5a150..9e88bba9ae3e 100644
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
