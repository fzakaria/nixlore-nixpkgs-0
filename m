From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: use __libc_secure_getenv instead of secure_getenv in patches
Date: Mon, 21 Sep 2026 11:16:22 +0000
Message-ID: <565505.patch.6978e0557063@nixpkgs.nixlore.dev>
In-Reply-To: <565505@nixpkgs.nixlore.dev>
References: <565505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565505/commits/6978e0557063666d9838c4f333868ce66bbd7e0d
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/nix-locale-archive.patch | 4 ++--
 pkgs/development/libraries/glibc/nix-nss-open-files.patch | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/glibc/nix-locale-archive.patch b/pkgs/development/libraries/glibc/nix-locale-archive.patch
index 15d679d3cf2e..a5bfc2bef3db 100644
--- a/pkgs/development/libraries/glibc/nix-locale-archive.patch
+++ b/pkgs/development/libraries/glibc/nix-locale-archive.patch
@@ -10,8 +10,8 @@ index 452e3eb6e3..e2016a8aab 100644
 +open_locale_archive (void)
 +{
 +  int fd = -1;
-+  char *versioned_path = secure_getenv ("LOCALE_ARCHIVE_2_27");
-+  char *path = secure_getenv ("LOCALE_ARCHIVE");
++  char *versioned_path = __libc_secure_getenv ("LOCALE_ARCHIVE_2_27");
++  char *path = __libc_secure_getenv ("LOCALE_ARCHIVE");
 +  if (versioned_path)
 +    fd = __open_nocancel (versioned_path, O_RDONLY|O_LARGEFILE|O_CLOEXEC);
 +  if (path && fd < 0)
diff --git a/pkgs/development/libraries/glibc/nix-nss-open-files.patch b/pkgs/development/libraries/glibc/nix-nss-open-files.patch
index 9a515c4662e2..05bd58f6e534 100644
--- a/pkgs/development/libraries/glibc/nix-nss-open-files.patch
+++ b/pkgs/development/libraries/glibc/nix-nss-open-files.patch
@@ -12,7 +12,7 @@ index 1db9e46127..3a567e0224 100644
 +
 +      #ifdef NIX_DATAFILE
 +      // use the Nix environment variable such as `NIX_ETC_PROTOCOLS`
-+      char *path = secure_getenv (NIX_DATAFILE);
++      char *path = __libc_secure_getenv (NIX_DATAFILE);
 +
 +      // if the environment variable is set, then read from the /nix/store entry instead
 +      if (path && path[0]) {
