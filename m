From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tzdata: Enable cross-build for mingw
Date: Mon, 02 Feb 2026 19:43:06 +0000
Message-ID: <486364.patch.50ac6eb1c98c@nixpkgs.nixlore.dev>
In-Reply-To: <486364@nixpkgs.nixlore.dev>
References: <486364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486364/commits/50ac6eb1c98c4ab3a7fab5727d9100d11760ff40
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tz/tzdata/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 146b46dc230d..298dd16960aa 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -56,6 +56,15 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS+=-DHAVE_SETENV=0"
     "CFLAGS+=-DHAVE_SYMLINK=0"
     "CFLAGS+=-DRESERVE_STD_EXT_IDS"
+    # sys/stat.h does exist on Windows for us
+    "CFLAGS+=-DHAVE_SYS_STAT_H=1"
+    # It is called st_ctime on windows, this forces that
+    # choice
+    "CFLAGS+=-DHAVE_STRUCT_STAT_ST_CTIM=0"
+    "CFLAGS+=-DHAVE_MEMPCPY=1"
+    "CFLAGS+=-DHAVE_GETRESUID=0"
+    "CFLAGS+=-DHAVE_GETEUID=0"
+    "CFLAGS+=-DHAVE_FCHMOD=0"
   ]
   ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
     "CFLAGS+=-DNETBSD_INSPIRED=0"
