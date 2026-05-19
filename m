From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux: fix NULL deref in control_write on uninitialized control client
Date: Tue, 19 May 2026 08:40:08 +0000
Message-ID: <521870.patch.8e576b4d10ad@nixpkgs.nixlore.dev>
In-Reply-To: <521870@nixpkgs.nixlore.dev>
References: <521870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521870/commits/8e576b4d10adc87ad55fd926278aaf5ad827831d
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.7
---
 pkgs/by-name/tm/tmux/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
index b5efd8d2c9b0..edc21ddf934f 100644
--- a/pkgs/by-name/tm/tmux/package.nix
+++ b/pkgs/by-name/tm/tmux/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   bison,
   libevent,
@@ -36,6 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VwOyR9YYhA/uyVRJbspNrKkJWJGYFFktwPnnwnIJ97s=";
   };
 
+  patches = [
+    # Fix NULL pointer dereference in control_write() when a control-mode
+    # client is notified before control_state has been allocated.
+    # https://github.com/tmux/tmux/issues/4980
+    (fetchpatch {
+      name = "tmux-control-notify-uninitialized.patch";
+      url = "https://github.com/tmux/tmux/commit/e5a2a25fafb8ee107c230d8acad694f6b635f8bb.patch";
+      hash = "sha256-UPbhMNnH1WJwTH/LVwjVonTqvNhyuniUrYm7iLVkCfg=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
