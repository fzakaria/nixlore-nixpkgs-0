From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: remove obsolete desktop launcher rewrite
Date: Sat, 21 Nov 2026 00:31:11 +0000
Message-ID: <591096.patch.89dceaebaa9e@nixpkgs.nixlore.dev>
In-Reply-To: <591096@nixpkgs.nixlore.dev>
References: <591096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591096/commits/89dceaebaa9e8b52eeb5bdc61ae39aea29d30abf
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/applications/office/libreoffice/wrapper.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
index d03994364fb3..4f8f0652779d 100644
--- a/pkgs/applications/office/libreoffice/wrapper.nix
+++ b/pkgs/applications/office/libreoffice/wrapper.nix
@@ -24,8 +24,6 @@
 
 let
   inherit (unwrapped) version;
-  major = lib.versions.major version;
-  minor = lib.versions.minor version;
 
   makeWrapperArgs = builtins.concatStringsSep " " (
     [
@@ -165,10 +163,6 @@ runCommand "${unwrapped.name}-wrapped"
           ln -s $dir $out/share/
         fi
       done
-      for f in $out/share/applications/*.desktop; do
-        substituteInPlace "$f" \
-          --replace "Exec=libreoffice${major}.${minor}" "Exec=soffice"
-      done
 
       mkdir -p $out/bin
       mkdir -p $out/lib/libreoffice/program
