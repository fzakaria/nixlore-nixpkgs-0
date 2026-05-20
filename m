From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-25.11] sssd: 2.12.0 -> 2.13.0
Date: Wed, 20 May 2026 11:40:18 +0000
Message-ID: <522211.patch.367d5a57128f@nixpkgs.nixlore.dev>
In-Reply-To: <522211@nixpkgs.nixlore.dev>
References: <522211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522211/commits/367d5a57128fdb3291a13d4bcee373c6d83f7184
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sssd/default.nix            |  4 ++--
 .../linux/sssd/fix-kerberos-version.patch          | 14 --------------
 2 files changed, 2 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/sssd/fix-kerberos-version.patch

diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
index 1566d3a1183c..4cd247e6aea7 100644
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -63,13 +63,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sssd";
-  version = "2.12.0";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "SSSD";
     repo = "sssd";
     tag = finalAttrs.version;
-    hash = "sha256-9F+D7qZKwnP1U0zJbvzy0f7dQSKkfgJrewDJ4p+Svgk=";
+    hash = "sha256-/zMF7+rpQpWNq7srK2/gP99tgq8s6uFAYb/ORoPO/9w=";
   };
 
   patches = [
diff --git a/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch b/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch
deleted file mode 100644
index 3634f96a0f4a..000000000000
--- a/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/external/pac_responder.m4 b/src/external/pac_responder.m4
-index 9072718..3501b6b 100644
---- a/src/external/pac_responder.m4
-+++ b/src/external/pac_responder.m4
-@@ -23,7 +23,8 @@ then
-         Kerberos\ 5\ release\ 1.18* | \
-         Kerberos\ 5\ release\ 1.19* | \
-         Kerberos\ 5\ release\ 1.20* | \
--        Kerberos\ 5\ release\ 1.21*)
-+        Kerberos\ 5\ release\ 1.21* | \
-+        Kerberos\ 5\ release\ 1.22*)
-             krb5_version_ok=yes
-             AC_MSG_RESULT([yes])
-             ;;
