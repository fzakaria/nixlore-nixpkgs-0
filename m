From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/acl: stop patching the Makefile
Date: Tue, 10 Nov 2026 21:11:29 +0000
Message-ID: <586406.patch.7b745537e03d@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406/commits/7b745537e03db92a1869f9697cc7c1c9820be839
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desired effect can also be achived by asking
make to set `RUN_LOG_COMPILER` while checking.
---
 nixos/tests/acl.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/acl.nix b/nixos/tests/acl.nix
index f9731daba19b..b5d10e528a69 100644
--- a/nixos/tests/acl.nix
+++ b/nixos/tests/acl.nix
@@ -8,12 +8,7 @@
 # Can't easily use a standard VM test because we need to have access to intermediate build results
 vmTools.runInLinuxVM (
   acl.overrideAttrs (old: {
-    postPatch = old.postPatch or "" + ''
-      # The runwrapper uses LD_PRELOAD to override available user/groups
-      substituteInPlace Makefile.in --replace-fail \
-        'RUN_LOG_COMPILER = $(srcdir)/test/runwrapper' \
-        'RUN_LOG_COMPILER = $(srcdir)/test/run'
-    '';
+    doCheck = true;
     nativeCheckInputs = old.nativeCheckInputs or [ ] ++ [
       perl
       # By default `ls` would come from bootstrap tools,
@@ -27,7 +22,10 @@ vmTools.runInLinuxVM (
       # since libtool may generate a lt- prefixed binary
       chmod -R 777 .libs
     '';
-    doCheck = true;
+    checkFlags = old.checkFlags or [ ] ++ [
+      # The runwrapper uses LD_PRELOAD to override available user/groups
+      "RUN_LOG_COMPILER=test/run"
+    ];
     outputs = [ "out" ];
     installPhase = ''
       touch $out
