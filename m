From: "Ilya Levin" <iluha@intiluha.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: mark clips sensitive for clipboard managers
Date: Fri, 23 Oct 2026 07:19:14 +0000
Message-ID: <577693.patch.5ed64b5677a0@nixpkgs.nixlore.dev>
In-Reply-To: <577693@nixpkgs.nixlore.dev>
References: <577693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577693/commits/5ed64b5677a0cd530152ed91aa074fac01de0ed9
X-GitHub-Login: intiluha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code Fable 5.1
---
 pkgs/by-name/pa/pass/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
index d7fc4bb943b7..f43463b0bf4d 100644
--- a/pkgs/by-name/pa/pass/package.nix
+++ b/pkgs/by-name/pa/pass/package.nix
@@ -3,6 +3,7 @@
   lib,
   pkgs,
   fetchurl,
+  fetchpatch,
   bash,
   buildEnv,
   coreutils,
@@ -110,6 +111,14 @@ stdenv.mkDerivation rec {
   patches = [
     ./set-correct-program-name-for-sleep.patch
     ./extension-dir.patch
+    # `pass -c` marks the clip sensitive (x-kde-passwordManagerHint, wl-clipboard >= 2.3.0),
+    # so clipboard managers like cliphist leave passwords out of their history.
+    # Submitted upstream: https://lists.zx2c4.com/pipermail/password-store/2026-March/004971.html
+    (fetchpatch {
+      name = "wl-copy-sensitive.patch";
+      url = "https://lists.zx2c4.com/pipermail/password-store/attachments/20260324/97e2610c/attachment.bin";
+      hash = "sha256-WcIOrxgQ5mOXVw5daCdRy/wG8dehyQU7bekmfesBsSM=";
+    })
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin ./no-darwin-getopt.patch;
 
