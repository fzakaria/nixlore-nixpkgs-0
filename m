From: "xxxxdc" <x2357110169@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: backport CVE-2026-136918
Date: Tue, 08 Dec 2026 05:51:59 +0000
Message-ID: <599075.patch.d3a880557e26@nixpkgs.nixlore.dev>
In-Reply-To: <599075@nixpkgs.nixlore.dev>
References: <599075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599075/commits/d3a880557e26185091c6f91ed7d6ed9bd3b32e24
X-GitHub-Login: xxxxdc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/fc/fceux/CVE-2026-136918.patch | 58 +++++++++++++++++++++
 pkgs/by-name/fc/fceux/package.nix           |  1 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/fc/fceux/CVE-2026-136918.patch

diff --git a/pkgs/by-name/fc/fceux/CVE-2026-136918.patch b/pkgs/by-name/fc/fceux/CVE-2026-136918.patch
new file mode 100644
index 000000000000..19fa01dc4fe1
--- /dev/null
+++ b/pkgs/by-name/fc/fceux/CVE-2026-136918.patch
@@ -0,0 +1,58 @@
+diff --git a/src/unif.cpp b/src/unif.cpp
+index 36702e3..2eadba5 100644
+--- a/src/unif.cpp
++++ b/src/unif.cpp
+@@ -38,6 +38,7 @@
+ #include <cstdio>
+ #include <cstdlib>
+ #include <cstring>
++#include <limits>
+ 
+ typedef struct {
+ 	char ID[4];
+@@ -278,13 +279,26 @@ static int LoadPRG(FCEUFILE *fp) {
+ }
+ 
+ static int SetBoardName(FCEUFILE *fp) {
+-	if (!(boardname = (uint8*)FCEU_malloc(uchead.info + 1)))
++	const size_t info = uchead.info;
++	constexpr size_t maxSize = std::numeric_limits<size_t>::max() - 1;
++	if (info > maxSize)
++	{
++		return(0);
++	}
++	boardname = (uint8*)FCEU_malloc(static_cast<size_t>(info) + 1);
++	if (boardname == nullptr)
++	{
+ 		return(0);
+-	FCEU_fread(boardname, 1, uchead.info, fp);
+-	boardname[uchead.info] = 0;
++	}
++	if (FCEU_fread(boardname, 1, info, fp) != info)
++	{
++		return(0);
++	}
++	boardname[info] = 0;
+ 	FCEU_printf(" Board name: %s\n", boardname);
+ 	sboardname = boardname;
+-	if (!memcmp(boardname, "NES-", 4) || !memcmp(boardname, "UNL-", 4) || !memcmp(boardname, "HVC-", 4) || !memcmp(boardname, "BTL-", 4) || !memcmp(boardname, "BMC-", 4))
++	if (info >= 4 &&
++		(!memcmp(boardname, "NES-", 4) || !memcmp(boardname, "UNL-", 4) || !memcmp(boardname, "HVC-", 4) || !memcmp(boardname, "BTL-", 4) || !memcmp(boardname, "BMC-", 4)))
+ 		sboardname += 4;
+ 	return(1);
+ }
+@@ -506,6 +520,14 @@ int LoadUNIFChunks(FCEUFILE *fp) {
+ 		}
+ 		if (!(FCEU_read32le(&uchead.info, fp)))
+ 			return 0;
++		const uint64 position = FCEU_ftell(fp);
++		const uint64 size = FCEU_fgetsize(fp);
++		if (position > size || uchead.info > size - position)
++		{
++			FCEU_printf("Invalid UNIF chunk %.4s: data extends beyond end of file.\n",
++				uchead.ID);
++			return 0;
++		}
+ 		t = 0;
+ 		x = 0;
+ 		while (bfunc[x].name) {
diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 4cf042e1d37d..1c3d134e138c 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://github.com/TASEmulators/fceux/pull/834
     ./0001-cmake-fix-qt6-build-on-linux.patch
+    ./CVE-2026-136918.patch
   ];
 
   nativeBuildInputs = [
