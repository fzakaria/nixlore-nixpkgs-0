From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzdata: fix build on mingw
Date: Thu, 12 Feb 2026 21:40:37 +0000
Message-ID: <489931.patch.5db5c5b32d1e@nixpkgs.nixlore.dev>
In-Reply-To: <489931@nixpkgs.nixlore.dev>
References: <489931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489931/commits/5db5c5b32d1e64b482c6e53e5696563fc47a6240
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tzdata 2025c added a few new flages we have to disable

(cherry picked from commit 33f9640cba3e3f71b5e2c971f1397a6004f43ea9)
---
 pkgs/by-name/tz/tzdata/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 146b46dc230d..a92873e965c4 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -53,7 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isWindows [
     "CFLAGS+=-DHAVE_DIRECT_H"
+    "CFLAGS+=-DHAVE_FCHMOD=0"
+    "CFLAGS+=-DHAVE_GETEUID=0"
+    "CFLAGS+=-DHAVE_GETRESUID=0"
+    "CFLAGS+=-DHAVE_MEMPCPY=1"
     "CFLAGS+=-DHAVE_SETENV=0"
+    "CFLAGS+=-DHAVE_STRUCT_STAT_ST_CTIM=0"
     "CFLAGS+=-DHAVE_SYMLINK=0"
     "CFLAGS+=-DRESERVE_STD_EXT_IDS"
   ]
