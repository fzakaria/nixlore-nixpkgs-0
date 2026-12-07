From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: fix loongarch64-linux build
Date: Mon, 07 Dec 2026 01:01:31 +0000
Message-ID: <598535.patch.24414c51aa11@nixpkgs.nixlore.dev>
In-Reply-To: <598535@nixpkgs.nixlore.dev>
References: <598535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598535/commits/24414c51aa11fb1aa07ef94c08aaebc22e43fcf5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e38770090bae9d3d4298e215bb743567a6778904)
---
 pkgs/applications/editors/vscode/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 0d4f23929221..cf73c02eb5f8 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -281,6 +281,11 @@ stdenv.mkDerivation (
       libjpeg8.out
       pipewire
       libei
+    ]
+    # electron-loong64 currently uses link_pulseaudio = true,
+    # which adds a DT_NEEDED entry for libpulse.so.0
+    ++ lib.optionals stdenv.hostPlatform.isLoongArch64 [
+      libpulseaudio
     ];
 
     runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
