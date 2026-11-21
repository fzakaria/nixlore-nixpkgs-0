From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: fix loongarch64-linux build
Date: Sat, 21 Nov 2026 19:03:22 +0000
Message-ID: <591421.patch.e38770090bae@nixpkgs.nixlore.dev>
In-Reply-To: <591421@nixpkgs.nixlore.dev>
References: <591421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591421/commits/e38770090bae9d3d4298e215bb743567a6778904
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index d264a30cbdd9..dd4b4a9e5e1a 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -302,6 +302,11 @@ stdenv.mkDerivation (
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
