From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libguestfs: add updateScript
Date: Sat, 04 Apr 2026 07:29:31 +0000
Message-ID: <506530.patch.83c9a1cc6e3f@nixpkgs.nixlore.dev>
In-Reply-To: <506530@nixpkgs.nixlore.dev>
References: <506530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506530/commits/83c9a1cc6e3f6a70c823a78d456c0b571080a84c
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 159f701a8bf6..81c0541cbdd2 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  gitUpdater,
   pkg-config,
   autoreconfHook,
   makeWrapper,
@@ -183,6 +184,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/libguestfs/libguestfs";
+    rev-prefix = "v";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Tools for accessing and modifying virtual machine disk images";
     license = with lib.licenses; [
