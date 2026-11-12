From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libixion: fix darwin build
Date: Thu, 12 Nov 2026 20:04:08 +0000
Message-ID: <587351.patch.253d6fd05cfa@nixpkgs.nixlore.dev>
In-Reply-To: <587351@nixpkgs.nixlore.dev>
References: <587351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587351/commits/253d6fd05cfa24e3e6b42f89f1ba829e0195436d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libixion/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libixion/package.nix b/pkgs/by-name/li/libixion/package.nix
index 0e39b8de19d2..2a72099e4f69 100644
--- a/pkgs/by-name/li/libixion/package.nix
+++ b/pkgs/by-name/li/libixion/package.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v72ihA/V21zM2xHe8t5MKYag1RUC9bWGpq7Sr7x+YIw=";
   };
 
+  # The python module doesn't link libpython; let the interpreter provide its symbols at load time
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/python/Makefile.am \
+      --replace-fail "ixion_la_LDFLAGS = -no-undefined" "ixion_la_LDFLAGS = -Wl,-undefined,dynamic_lookup"
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
