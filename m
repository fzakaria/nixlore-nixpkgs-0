From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vesktop: add X11 libraries for uiohook-napi
Date: Sat, 21 Nov 2026 05:09:22 +0000
Message-ID: <591162.patch.bc0a78f3ea29@nixpkgs.nixlore.dev>
In-Reply-To: <591162@nixpkgs.nixlore.dev>
References: <591162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591162/commits/bc0a78f3ea29a3c4c895bff51724d43da71105a0
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 1524b6253ac5..0546f90c32a7 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -12,6 +12,10 @@
   libicns,
   pipewire,
   libpulseaudio,
+  libx11,
+  libxrandr,
+  libxt,
+  libxtst,
   autoPatchelfHook,
   pnpm_12,
   fetchPnpmDeps,
@@ -73,6 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libpulseaudio
+    libx11
+    libxrandr
+    libxt
+    libxtst
     pipewire
     (lib.getLib stdenv.cc.cc)
   ];
