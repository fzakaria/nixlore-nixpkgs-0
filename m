From: "ShellWen" <me@shellwen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.ark: add pkg-config to enable Zstd, LZMA, and XZ in zip
Date: Sun, 29 Nov 2026 21:52:33 +0000
Message-ID: <595246.patch.9d5fd788f052@nixpkgs.nixlore.dev>
In-Reply-To: <595246@nixpkgs.nixlore.dev>
References: <595246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595246/commits/9d5fd788f0523c5fb6360ca1a8c3d78134d384c2
X-GitHub-Login: ShellWen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/kde/gear/ark/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/kde/gear/ark/default.nix b/pkgs/kde/gear/ark/default.nix
index 23c77e11ac02..12f3d5488766 100644
--- a/pkgs/kde/gear/ark/default.nix
+++ b/pkgs/kde/gear/ark/default.nix
@@ -1,11 +1,14 @@
 {
   mkKdeDerivation,
+  pkg-config,
   libarchive,
   libzip,
 }:
 mkKdeDerivation {
   pname = "ark";
 
+  extraNativeBuildInputs = [ pkg-config ];
+
   extraBuildInputs = [
     libarchive
     (libzip.override { withOpenssl = true; })
