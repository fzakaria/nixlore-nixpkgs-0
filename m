From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] qubes-gui-daemon: less aggressive library loading fix
Date: Wed, 11 Sep 2024 15:55:57 +0000
Message-ID: <341215.patch.ac7f2356c9af@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/ac7f2356c9af5b063c91b8c8bac69cb00498a9a4
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-make-shmoverride-initfirst.patch | 96 ++++++++++++++++---
 1 file changed, 83 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch b/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch
index 0091ef3a24c2..edb97fd44fbd 100644
--- a/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch
+++ b/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch
@@ -1,25 +1,95 @@
-From bdc4bea56e3e034e9b117bc1fdd5aeb601caf5f1 Mon Sep 17 00:00:00 2001
+From a1b6626aed57028af0e24fd220be38a6caabcb0f Mon Sep 17 00:00:00 2001
 From: Yaroslav Bolyukin <iam@lach.pw>
 Date: Wed, 25 Sep 2024 23:34:35 +0200
 Subject: [PATCH] fix: make shmoverride initfirst
 
 ---
- shmoverride/Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
+ shmoverride/shmoverride.c | 22 ++++++++++++++++++++--
+ 1 file changed, 20 insertions(+), 2 deletions(-)
 
-diff --git a/shmoverride/Makefile b/shmoverride/Makefile
-index 854742f..e3f9b70 100644
---- a/shmoverride/Makefile
-+++ b/shmoverride/Makefile
-@@ -37,7 +37,7 @@ all: shmoverride.so X-wrapper-qubes
+diff --git a/shmoverride/shmoverride.c b/shmoverride/shmoverride.c
+index d399905..3cd9536 100644
+--- a/shmoverride/shmoverride.c
++++ b/shmoverride/shmoverride.c
+@@ -72,6 +72,8 @@ static int (*real_munmap) (void *shmaddr, size_t len);
+ static int (*real_fstat64) (VER_ARG int fd, struct stat64 *buf);
+ static int (*real_fstat)(VER_ARG int fd, struct stat *buf);
  
- shmoverride.so: shmoverride.o ./list.o
- 	$(CC) $(CFLAGS) $(extra_cflags) -shared -o shmoverride.so \
--		shmoverride.o list.o -ldl -lxenctrl -lxengnttab -Wl,-Bsymbolic
-+		shmoverride.o list.o -ldl -lxenctrl -lxengnttab -Wl,-Bsymbolic -Wl,-z,initfirst
++static int try_init(void);
++
+ static struct stat global_buf;
+ static int gntdev_fd = -1;
  
- vpath %.c ../common
+@@ -84,7 +86,7 @@ static int xc_hnd;
+ static xengnttab_handle *xgt;
+ static char __shmid_filename[SHMID_FILENAME_LEN];
+ static char *shmid_filename = NULL;
+-static int idfd = -1, display = -1;
++static int idfd = -1, display = -1, init_called = 0;
  
+ static uint8_t *mmap_mfns(struct shm_args_hdr *shm_args) {
+     uint8_t *map;
+@@ -151,6 +153,8 @@ ASM_DEF(void *, mmap,
+         real_fstat = FSTAT;
+     }
+ 
++    try_init();
++
+ #if defined MAP_ANON && defined MAP_ANONYMOUS && (MAP_ANONYMOUS) != (MAP_ANON)
+ # error header bug (def mismatch)
+ #endif
+@@ -217,6 +221,9 @@ ASM_DEF(int, munmap, void *addr, size_t len)
+ {
+     if (len > SIZE_MAX - XC_PAGE_SIZE)
+         abort();
++
++    try_init();
++
+     const uintptr_t addr_int = (uintptr_t)addr;
+     const uintptr_t rounded_addr = addr_int & ~(uintptr_t)(XC_PAGE_SIZE - 1);
+     return real_munmap((void *)rounded_addr, len + (addr_int - rounded_addr));
+@@ -438,6 +445,7 @@ static int assign_off(off_t *off) {
+ 
+ #define STAT(id)                                          \
+ ASM_DEF(int, f ## id, int filedes, struct id *buf) {      \
++    try_init();                                           \
+     int res = real_f ## id(VER filedes, buf);             \
+     if (res ||                                            \
+         !S_ISCHR(buf->st_mode) ||                         \
+@@ -454,6 +462,7 @@ STAT(stat64)
+ #ifdef _STAT_VER
+ #define STAT(id)                                                    \
+ ASM_DEF(int, __fx ## id, int ver, int filedes, struct id *buf) {    \
++    try_init();                                                     \
+     if (ver != _STAT_VER) {                                         \
+         fprintf(stderr,                                             \
+                 "Wrong _STAT_VER: got %d, expected %d, libc has incompatibly changed\n", \
+@@ -467,8 +476,13 @@ STAT(stat64)
+ #undef STAT
+ #endif
+ 
+-int __attribute__ ((constructor)) initfunc(void)
++static int try_init(void)
+ {
++    // Ideally it is being called in constructor, if something is calling this before
++    // constructor - we're assuming it is not multi-threaded code.
++    if (__builtin_expect(init_called, 1)) return 0;
++    init_called = 1;
++
+     unsetenv("LD_PRELOAD");
+     fprintf(stderr, "shmoverride constructor running\n");
+     dlerror();
+@@ -581,6 +595,10 @@ cleanup:
+     shm_args = NULL;
+     return 0;
+ }
++int __attribute__ ((constructor)) initfunc(void)
++{
++    return try_init();
++}
+ 
+ int __attribute__ ((destructor)) descfunc(void)
+ {
 -- 
 2.46.0
 
