From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/42] chrony: set `__darwinAllowLocalNetworking`, don't try to create /etc, unbreak
Date: Sat, 31 Oct 2026 23:28:54 +0000
Message-ID: <581583.patch.2761b84c50a8@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/2761b84c50a8d2834fbcde47353e6fdbdafe4806
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents chrony's install script from trying to create /etc at
build-time.
---
 pkgs/by-name/ch/chrony/makefile.patch | 4 ++--
 pkgs/by-name/ch/chrony/package.nix    | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chrony/makefile.patch b/pkgs/by-name/ch/chrony/makefile.patch
index be15ccb5cb22..322657275a18 100644
--- a/pkgs/by-name/ch/chrony/makefile.patch
+++ b/pkgs/by-name/ch/chrony/makefile.patch
@@ -11,10 +11,10 @@ index ef100a4..47f54f4 100644
  LOCALSTATEDIR = @LOCALSTATEDIR@
  CHRONYVARDIR = @CHRONYVARDIR@
  DESTDIR =
-@@ -86,9 +86,7 @@ getdate :
+@@ -86,9 +86,6 @@ getdate :
  
  install: chronyd chronyc
- 	[ -d $(DESTDIR)$(SYSCONFDIR) ] || mkdir -p $(DESTDIR)$(SYSCONFDIR)
+-	[ -d $(DESTDIR)$(SYSCONFDIR) ] || mkdir -p $(DESTDIR)$(SYSCONFDIR)
 -	[ -d $(DESTDIR)$(SBINDIR) ] || mkdir -p $(DESTDIR)$(SBINDIR)
  	[ -d $(DESTDIR)$(BINDIR) ] || mkdir -p $(DESTDIR)$(BINDIR)
 -	[ -d $(DESTDIR)$(CHRONYVARDIR) ] || mkdir -p $(DESTDIR)$(CHRONYVARDIR)
diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index 6eb1cd4c2bb1..512cfb7ab8c3 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (nixosTests) chrony chrony-ptp;
   };
 
+  __darwinAllowLocalNetworking = true;
   meta = {
     description = "Sets your computer's clock from time servers on the Net";
     homepage = "https://chrony-project.org/";
@@ -77,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
         darwin
         illumos
       ];
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       thoughtpolice
       vifino
