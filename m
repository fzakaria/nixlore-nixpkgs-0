From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] liblsl: minor formatting stuff
Date: Sun, 28 Jun 2026 07:14:00 +0000
Message-ID: <536218.patch.50dea106778c@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/50dea106778c23cdda007265b5a23d064cb3ccf9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 94f4694a873a..296d6096a824 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -16,14 +16,17 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash = "sha256-Xu/Bdv+aA+XG/fPBNDPcHELem17vaV86e6F8zfVI//o=";
   };
-  passthru.updateScript = nix-update-script { };
 
   __structuredAttrs = true;
   strictDeps = true;
   separateDebugInfo = true;
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = [ "-DLSL_UNIXFOLDERS=ON" ];
+  cmakeFlags = [
+    (lib.cmakeBool "LSL_UNIXFOLDERS" true)
+  ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "C++ lsl library for multi-modal time-synched data transmission over the local network";
