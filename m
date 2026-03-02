From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] corretto: use openjdk build flags
Date: Mon, 02 Mar 2026 07:48:18 +0000
Message-ID: <495733.patch.e13089578eaf@nixpkgs.nixlore.dev>
In-Reply-To: <495733@nixpkgs.nixlore.dev>
References: <495733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495733/commits/e13089578eaf6461aeb8f5679910999ee689dd66
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corretto builds now include the configure flags from the corresponding
OpenJDK (Nix) package. This means that all openjdk-specific flag-based
fixes are automatically included. We probably should have always built
Corretto like this.
Importantly, this also cause Corretto builds to use adoptium/temurin as
boot jdk.
---
 pkgs/development/compilers/corretto/11.nix          | 6 ------
 pkgs/development/compilers/corretto/mk-corretto.nix | 7 +++++++
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/corretto/11.nix b/pkgs/development/compilers/corretto/11.nix
index 295d5c6a3037..2cc73e4f4071 100644
--- a/pkgs/development/compilers/corretto/11.nix
+++ b/pkgs/development/compilers/corretto/11.nix
@@ -20,12 +20,6 @@ let
       ;
     jdk = jdk11;
     gradle = gradle_8;
-    extraConfig = [
-      # jdk11 is built with --disable-warnings-as-errors (see openjdk/11.nix)
-      # because of several compile errors. We need to include this parameter for
-      # Corretto, too.
-      "--disable-warnings-as-errors"
-    ];
     version = "11.0.29.7.1";
     src = fetchFromGitHub {
       owner = "corretto";
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index df9282fb7abc..ef5bc738e8a4 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -44,6 +44,7 @@ jdk.overrideAttrs (
     postPatch =
       let
         extra_config = builtins.concatStringsSep " " extraConfig;
+        jdk_configure_flags = "'" + builtins.concatStringsSep "', '" oldAttrs.configureFlags + "'";
       in
       (oldAttrs.postPatch or "")
       + ''
@@ -70,6 +71,12 @@ jdk.overrideAttrs (
           substituteInPlace $file --replace-warn "workingDir '/usr/bin'" "workingDir '.'"
         done
 
+        # Prepend corresponding OpenJDK flags to Corretto's own configure flags.
+        # This will provide us with the version-specific fixes (see
+        # openjdk/generic.nix) while giving Corretto's flags precedence.
+        # Note that the OpenJdK flags contain "--with-boot-jdk=..."!
+        substituteInPlace build.gradle --replace-fail "correttoCommonFlags = [" "correttoCommonFlags = [${jdk_configure_flags} ,"
+        # Finally, *append* nix-corretto-version specific flags.
         gradleFlagsArray+=(-Pcorretto.extra_config="${extra_config}")
       '';
 
