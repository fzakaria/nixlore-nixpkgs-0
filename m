From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liborcus: fix darwin build
Date: Thu, 12 Nov 2026 20:04:09 +0000
Message-ID: <587351.patch.2ecea98898d1@nixpkgs.nixlore.dev>
In-Reply-To: <587351@nixpkgs.nixlore.dev>
References: <587351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587351/commits/2ecea98898d12df9cc9d3ec2da80fffb51703c5a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/liborcus/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/liborcus/package.nix b/pkgs/by-name/li/liborcus/package.nix
index acb3f9636eb6..12bff1bffdf3 100644
--- a/pkgs/by-name/li/liborcus/package.nix
+++ b/pkgs/by-name/li/liborcus/package.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vR/TtfUOa2Fmc4APfqG+Xu+mTAILGV+/JJnnmNHNJdQ=";
   };
 
+  # The python modules don't link libpython; let the interpreter provide its symbols at load time
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/python/Makefile.am \
+      --replace-fail "_LDFLAGS = -no-undefined -module" "_LDFLAGS = -Wl,-undefined,dynamic_lookup -module"
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
