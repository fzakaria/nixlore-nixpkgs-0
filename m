From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: fix NVENC probe driver lookup
Date: Mon, 24 Aug 2026 19:51:38 +0000
Message-ID: <556179.patch.a7e4cbc3ed1a@nixpkgs.nixlore.dev>
In-Reply-To: <556179@nixpkgs.nixlore.dev>
References: <556179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556179/commits/a7e4cbc3ed1a567337a371934f6d1ac79bba19d5
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NVENC probe loads libnvidia-encode.so.1 at runtime. Add the driver RUNPATH to the wrapped executable that performs the lookup.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/applications/video/obs-studio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 4397b03bb805..a1df2b4c1ded 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -233,6 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = lib.concatStrings [
     (lib.optionalString stdenv.hostPlatform.isLinux ''
+      addDriverRunpath $out/bin/.obs-nvenc-test-wrapped
       addDriverRunpath $out/lib/lib*.so
       addDriverRunpath $out/lib/obs-plugins/*.so
     '')
