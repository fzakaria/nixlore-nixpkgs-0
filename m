From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cope: unbreak
Date: Fri, 29 May 2026 19:07:04 +0000
Message-ID: <525681.patch.26d180eac201@nixpkgs.nixlore.dev>
In-Reply-To: <525681@nixpkgs.nixlore.dev>
References: <525681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525681/commits/26d180eac2014aa909faf0168eda40e25d5bf860
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cope/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
index 0c62015faec9..90e296b853c7 100644
--- a/pkgs/by-name/co/cope/package.nix
+++ b/pkgs/by-name/co/cope/package.nix
@@ -14,6 +14,12 @@ perlPackages.buildPerlPackage {
     rev = "6d0322a8493361ad32e454b97998df715dbe7b97";
     hash = "sha256-VQveV7avM/4nbLroyujJaSoVAP3pXhwrzqzI3eMzxVo=";
   };
+
+  postPatch = ''
+    substituteInPlace lib/App/Cope.pm \
+      --replace-warn "feature->import( ':5.10' );" "require feature; feature->import( ':5.10' );"
+  '';
+
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = with perlPackages; [
@@ -67,6 +73,5 @@ perlPackages.buildPerlPackage {
       gpl1Plus
     ];
     maintainers = with lib.maintainers; [ deftdawg ];
-    broken = true; # requires old Perl we don't ship anymore
   };
 }
