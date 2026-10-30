From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megacmd: 2.6.0 -> 2.7.0
Date: Fri, 30 Oct 2026 00:06:15 +0000
Message-ID: <580737.patch.f75b805e341b@nixpkgs.nixlore.dev>
In-Reply-To: <580737@nixpkgs.nixlore.dev>
References: <580737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580737/commits/f75b805e341b53d7bd055fa97075f459ad385a55
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/me/megacmd/disable-updater.patch | 10 +++++-----
 pkgs/by-name/me/megacmd/package.nix           |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/megacmd/disable-updater.patch b/pkgs/by-name/me/megacmd/disable-updater.patch
index b8565ed70d78..f1e6d38ef062 100644
--- a/pkgs/by-name/me/megacmd/disable-updater.patch
+++ b/pkgs/by-name/me/megacmd/disable-updater.patch
@@ -57,15 +57,15 @@ index 9110ae31..aeb3b1e1 100644
              else if (isBareCommand(l, "update")) //if extra args are received, it'll be processed by executer
              {
                  string confirmationQuery("This might require restarting MEGAcmd. Are you sure to continue");
-@@ -4684,7 +4684,7 @@ void megacmd()
+@@ -5049,7 +5049,7 @@ void greetStateListener(int clientID)
  
-                 std::string s;
+     std::string s;
  
 -#if defined(_WIN32) || defined(__APPLE__)
 +#ifdef ENABLE_UPDATER
-                 ostringstream os;
-                 auto updatMsgOpt = lookForAvailableNewerVersions(api);
-                 //TODO: have this executed in worker thread instead (see MegaCmdExecuter::mayExecutePendingStuffInWorkerThread)
+     ostringstream os;
+     auto updatMsgOpt = lookForAvailableNewerVersions(api);
+     //TODO: have this executed in worker thread instead (see MegaCmdExecuter::mayExecutePendingStuffInWorkerThread)
 diff --git a/src/megacmdcommonutils.h b/src/megacmdcommonutils.h
 index 039d7b81..977dbb67 100644
 --- a/src/megacmdcommonutils.h
diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
index c9a0f1af80ef..48f87ecebc47 100644
--- a/pkgs/by-name/me/megacmd/package.nix
+++ b/pkgs/by-name/me/megacmd/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "megacmd";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "meganz";
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "${finalAttrs.version}_Linux";
     fetchSubmodules = true;
     postCheckout = "git -C $out/sdk rev-parse --short HEAD > $out/sdk/.gitrev";
-    hash = "sha256-sqclkEm6BCyk6GhMutyt9TGsevGIwrTMGSwrPGar1nI=";
+    hash = "sha256-UCjGfxr4BmRfcevmbsFmx1NjgCBNksh4qxYhw9Z3M3g=";
   };
 
   __structuredAttrs = true;
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cryptopp
-    curl
+    (curl.override { websocketSupport = true; })
     ffmpeg
     fuse3
     icu
