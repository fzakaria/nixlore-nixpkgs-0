From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] petidomo: fix build with gcc15
Date: Mon, 04 May 2026 00:36:38 +0000
Message-ID: <516286.patch.63e5d6b5d3af@nixpkgs.nixlore.dev>
In-Reply-To: <516286@nixpkgs.nixlore.dev>
References: <516286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516286/commits/63e5d6b5d3af307f86a8aeaa90d207976b6d70cf
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petidomo/fix-gcc15.patch | 68 ++++++++++++++++++++++++
 pkgs/by-name/pe/petidomo/package.nix     |  7 ++-
 2 files changed, 74 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pe/petidomo/fix-gcc15.patch

diff --git a/pkgs/by-name/pe/petidomo/fix-gcc15.patch b/pkgs/by-name/pe/petidomo/fix-gcc15.patch
new file mode 100644
index 000000000000..6a35ac0b9985
--- /dev/null
+++ b/pkgs/by-name/pe/petidomo/fix-gcc15.patch
@@ -0,0 +1,68 @@
+diff --git a/liblists/lists.h b/liblists/lists.h
+index 6643552..982c8bc 100644
+--- a/liblists/lists.h
++++ b/liblists/lists.h
+@@ -32,7 +32,7 @@
+ #ifndef __cplusplus
+ #ifndef PETIDOMO_HAS_DEFINED_BOOL
+ #  define PETIDOMO_HAS_DEFINED_BOOL 1
+-typedef int bool;
++#include <stdbool.h>
+ #endif
+ #ifndef FALSE
+ #  define FALSE (0==1)
+diff --git a/libtext/text.h b/libtext/text.h
+index a258c79..1fd5274 100644
+--- a/libtext/text.h
++++ b/libtext/text.h
+@@ -36,7 +36,7 @@ extern "C" {
+ #ifndef __cplusplus
+ #ifndef PETIDOMO_HAS_DEFINED_BOOL
+ #  define PETIDOMO_HAS_DEFINED_BOOL 1
+-typedef int bool;
++#include <stdbool.h>
+ #endif
+ 
+ #ifndef FALSE
+diff --git a/petidomo.h b/petidomo.h
+index d503de0..a0c1308 100644
+--- a/petidomo.h
++++ b/petidomo.h
+@@ -26,7 +26,7 @@
+ 
+ #ifndef PETIDOMO_HAS_DEFINED_BOOL
+ #    define PETIDOMO_HAS_DEFINED_BOOL 1
+-     typedef int bool;
++#include <stdbool.h>
+ #endif
+ 
+ #ifndef DEBUG_DMALLOC
+@@ -135,7 +135,7 @@ struct Mail
+     };
+ 
+ void RemoveCarrigeReturns(char *buffer);
+-int isRFC822Address(const char *buffer);
++bool isRFC822Address(const char *buffer);
+ int ParseAddressLine(char *buffer);
+ int ParseReplyToLine(char *buffer);
+ int ParseFromLine(char *buffer);
+@@ -157,8 +157,8 @@ int ArchiveMail(const struct Mail *MailStruct, const char *listname);
+ /********** authen.c **********/
+ 
+ int FindBodyPassword(struct Mail *MailStruct);
+-int isValidAdminPassword(const char *password, const char *listname);
+-int isValidPostingPassword(const char *password, const char *listname);
++bool isValidAdminPassword(const char *password, const char *listname);
++bool isValidPostingPassword(const char *password, const char *listname);
+ 
+ /********** filter.c **********/
+ 
+@@ -226,7 +226,7 @@ const char *getPassword(void  );
+ /********** tool.c **********/
+ 
+ char *buildFuzzyMatchAddress(const char *);
+-int isValidListName(const char *);
++bool isValidListName(const char *);
+ bool isSubscribed(const char *, const char *, char **, char **, bool);
+ 
+ /********** unsubscribe.c **********/
diff --git a/pkgs/by-name/pe/petidomo/package.nix b/pkgs/by-name/pe/petidomo/package.nix
index f277e5e3dfbd..bb66483f5d96 100644
--- a/pkgs/by-name/pe/petidomo/package.nix
+++ b/pkgs/by-name/pe/petidomo/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ddNw0fq2MQLJd6YCmIkf9lvq9/Xscl94Ds8xR1hfjXQ=";
   };
 
+  patches = [
+    # https://github.com/peti/petidomo/pull/1
+    ./fix-gcc15.patch
+  ];
+
   buildInputs = [
     flex
     bison
@@ -38,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://petidomo.sourceforge.net/";
     description = "Simple and easy to administer mailing list server";
     license = lib.licenses.gpl3Plus;
-
+    mainProgram = "petidomo";
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.peti ];
   };
