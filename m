From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tayga: fix build on 32-bit host platform
Date: Thu, 04 Sep 2025 08:04:29 +0000
Message-ID: <440083.patch.581372390f47@nixpkgs.nixlore.dev>
In-Reply-To: <440083@nixpkgs.nixlore.dev>
References: <440083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440083/commits/581372390f4793f003acbbfd28b7e84a31cc7f0d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tayga/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ta/tayga/package.nix b/pkgs/by-name/ta/tayga/package.nix
index 718bf40dbd0d..b665e0ff2ed3 100644
--- a/pkgs/by-name/ta/tayga/package.nix
+++ b/pkgs/by-name/ta/tayga/package.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "CC=${lib.getExe stdenv.cc}" ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.is32bit {
+    NIX_CFLAGS_COMPILE = "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64";
+  };
+
   preBuild = ''
     echo "#define TAYGA_VERSION \"${finalAttrs.version}\"" > version.h
   '';
