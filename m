From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:37:51 +0000
Message-ID: <577803.patch.13307d8861cd@nixpkgs.nixlore.dev>
In-Reply-To: <577803@nixpkgs.nixlore.dev>
References: <577803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577803/commits/13307d8861cdf3f4db441c3afffeb3080e84b1ef
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gp/gpac/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 54b9e0b45eb9..f4ca21c8cd54 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cacert,
   gitUpdater,
   unstableGitUpdater,
   cctools,
@@ -112,6 +113,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    rm $out/share/gpac/res/ca-bundle.crt
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/gpac/res/ca-bundle.crt
+  '';
+
   passthru.updateScript = channelToUse.updateScript;
 
   meta = {
