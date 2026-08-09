From: "EKHH" <90589480+EKHH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: set JAVA_HOME
Date: Sun, 09 Aug 2026 12:30:21 +0000
Message-ID: <550768.patch.9eeb54d21400@nixpkgs.nixlore.dev>
In-Reply-To: <550768@nixpkgs.nixlore.dev>
References: <550768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550768/commits/9eeb54d21400ef9bc400e2fc326e80ee1b94cd06
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 1 +
 pkgs/applications/office/libreoffice/wrapper.nix | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 839ec6db93d2..cc8a9e5f959b 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -811,6 +811,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit srcs;
+    inherit withJava;
     jdk = if withJava then jre' else null;
     python = python3; # for unoconv
     updateScript = [
diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
index 165482e3bf16..e66d6fa895f4 100644
--- a/pkgs/applications/office/libreoffice/wrapper.nix
+++ b/pkgs/applications/office/libreoffice/wrapper.nix
@@ -118,6 +118,11 @@ let
         fi
       '')
     ]
+    ++ lib.optionals unwrapped.withJava [
+      "--set"
+      "JAVA_HOME"
+      "${unwrapped.jdk.home}"
+    ]
     ++ [
       "--inherit-argv0"
     ]
