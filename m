From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: 2.12.0 -> 2.13.0
Date: Sat, 09 May 2026 21:03:11 +0000
Message-ID: <518498.patch.780f01613dc4@nixpkgs.nixlore.dev>
In-Reply-To: <518498@nixpkgs.nixlore.dev>
References: <518498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518498/commits/780f01613dc4f503af3a54ab6ce98f731a37c8a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sssd/fix-kerberos-version.patch | 14 --------------
 pkgs/by-name/ss/sssd/package.nix                | 13 +++++--------
 2 files changed, 5 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/ss/sssd/fix-kerberos-version.patch

diff --git a/pkgs/by-name/ss/sssd/fix-kerberos-version.patch b/pkgs/by-name/ss/sssd/fix-kerberos-version.patch
deleted file mode 100644
index 3634f96a0f4a..000000000000
--- a/pkgs/by-name/ss/sssd/fix-kerberos-version.patch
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
diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 8a4acc859ec4..8e959a56f053 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -65,21 +65,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sssd";
-  version = "2.12.0";
+  version = "2.13.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "SSSD";
     repo = "sssd";
     tag = finalAttrs.version;
-    hash = "sha256-9F+D7qZKwnP1U0zJbvzy0f7dQSKkfgJrewDJ4p+Svgk=";
+    hash = "sha256-/zMF7+rpQpWNq7srK2/gP99tgq8s6uFAYb/ORoPO/9w=";
   };
 
-  patches = [
-    # Keep in mind to check /src/external/pac_responder.m4 for Kerberos compatibility before update Kerberos !!!
-    # Fix Kerberos Support version for PAC responder
-    #./fix-kerberos-version.patch
-  ];
-
   postPatch = ''
     patchShebangs ./sbus_generate.sh.in
   '';
