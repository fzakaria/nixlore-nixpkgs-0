From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libdrm: enable strictDeps
Date: Tue, 20 Oct 2026 11:22:02 +0000
Message-ID: <576355.patch.74145f3fc537@nixpkgs.nixlore.dev>
In-Reply-To: <576355@nixpkgs.nixlore.dev>
References: <576355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576355/commits/74145f3fc5370f1c360d0d464e05d4046411439c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdrm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libdrm/package.nix b/pkgs/by-name/li/libdrm/package.nix
index 1694ed47d7c0..4fb5bb258b6f 100644
--- a/pkgs/by-name/li/libdrm/package.nix
+++ b/pkgs/by-name/li/libdrm/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withIntel libpciaccess
   ++ lib.optional withValgrind valgrind-light;
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dinstall-test-programs=true"
     "-Dcairo-tests=disabled"
