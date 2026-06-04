From: "will" <will.bradshaw50@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-coding-agent: remove koffi removal (it has been removed upstream)
Date: Thu, 04 Jun 2026 04:17:31 +0000
Message-ID: <527836.patch.726fd9f7993e@nixpkgs.nixlore.dev>
In-Reply-To: <527836@nixpkgs.nixlore.dev>
References: <527836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527836/commits/726fd9f7993e5a6fc427f0441baa2dd63e84b615
X-GitHub-Login: wra-bradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 05a9ce5246de..8c1c2386cdb9 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -71,8 +71,6 @@ buildNpmPackage (finalAttrs: {
   + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
     # Remove foreign Linux binaries that make audit-tmpdir try to inspect ELF
     # RPATHs with patchelf
-    find "$nm/koffi/build/koffi" -mindepth 1 -maxdepth 1 -type d \
-      ! -name 'darwin_*' -exec rm -r {} +
     rm -rf \
       "$nm/@anthropic-ai/sandbox-runtime/dist/vendor/seccomp" \
       "$nm/@anthropic-ai/sandbox-runtime/vendor/seccomp"
