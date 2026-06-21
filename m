From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] terminal-notifier: fix relative path arguments
Date: Sun, 21 Jun 2026 10:41:25 +0000
Message-ID: <533878.patch.93711db5e441@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878/commits/93711db5e441f1e7b06ee983c19818fb93f4ed3a
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper's `--chdir` cd'd into the .app bundle before exec, so relative
path arguments (e.g. `-contentImage`) resolved against the bundle rather
than the user's working directory.

The chdir originally let the kernel find the bundle's `Info.plist` (and
thus the bundle identifier macOS notifications require) back when the
wrapper exec'd the binary by a relative path
(9d1748d384efd1baa17152e71db9d305d635db4b). makeWrapper now execs it by
its absolute path inside the bundle, so `Info.plist` is found regardless
of the working directory and the chdir is obsolete.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/te/terminal-notifier/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index e35d8dcebbb6..50638708a9d8 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -47,8 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper \
       $out/Applications/terminal-notifier.app/Contents/MacOS/terminal-notifier \
-      $out/bin/terminal-notifier \
-      --chdir $out/Applications/terminal-notifier.app
+      $out/bin/terminal-notifier
 
     runHook postInstall
   '';
