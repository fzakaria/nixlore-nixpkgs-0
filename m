From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyobjloader: fix build with cmake 4
Date: Tue, 07 Oct 2025 13:30:44 +0000
Message-ID: <449505.patch.1c7cbe4f5b14@nixpkgs.nixlore.dev>
In-Reply-To: <449505@nixpkgs.nixlore.dev>
References: <449505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449505/commits/1c7cbe4f5b14aa59940327f54f54ed3091587868
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyobjloader/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tinyobjloader/package.nix b/pkgs/by-name/ti/tinyobjloader/package.nix
index a48259172c45..2a14104854b9 100644
--- a/pkgs/by-name/ti/tinyobjloader/package.nix
+++ b/pkgs/by-name/ti/tinyobjloader/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];
+
   # https://github.com/tinyobjloader/tinyobjloader/issues/336
   postPatch = ''
     substituteInPlace tinyobjloader.pc.in \
