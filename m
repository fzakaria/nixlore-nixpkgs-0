From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cameractrls: fix snd_seq_client_info struct layout
Date: Sat, 05 Dec 2026 10:23:39 +0000
Message-ID: <597876.patch.292725ad64da@nixpkgs.nixlore.dev>
In-Reply-To: <597876@nixpkgs.nixlore.dev>
References: <597876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597876/commits/292725ad64dae3d50a5bd960eb7ceac6d591c4a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream commit a09a3ea80276ee4c8d8e52eed82518433f7f9a16 from
soyersoyer/cameractrls (fixes upstream #99) to add the missing 32-byte
event_filter field to snd_seq_client_info in cameraptzmidi.py.

Without this field, ctypes allocates 156 bytes instead of the 188 bytes
expected by alsa-lib's snd_seq_query_next_client, crashing cameraptzmidi -l
on Python 3.14.

(cherry picked from commit d910a0b1d4c228be427cd5efcadc02d97c1791d3)
---
 pkgs/by-name/ca/cameractrls/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ca/cameractrls/package.nix b/pkgs/by-name/ca/cameractrls/package.nix
index 8bbb9ebfde91..0f2cec4c41d4 100644
--- a/pkgs/by-name/ca/cameractrls/package.nix
+++ b/pkgs/by-name/ca/cameractrls/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
   glibc,
   SDL2,
   libjpeg_turbo,
@@ -50,6 +51,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-WtFwi7X2RvOqx8sYLhzurm6DYbwbVOswYJfb17aORF0=";
   };
 
+  patches = [
+    # Fix missing event_filter field in snd_seq_client_info struct layout
+    # causing SIGSEGV under Python 3.14 (upstream issue #99).
+    (fetchpatch {
+      url = "https://github.com/soyersoyer/cameractrls/commit/a09a3ea80276ee4c8d8e52eed82518433f7f9a16.patch";
+      hash = "sha256-4PLgSS5I8IjiDrwUm+vPMsENatWynGSJqhOolKglzNY=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace cameractrlsd.py \
       --replace-fail "ctypes.util.find_library('c')" '"${lib.getLib glibc}/lib/libc.so.6"'
