From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcbor: clean up rebuild avoidance
Date: Thu, 11 Sep 2025 16:56:41 +0000
Message-ID: <442096.patch.14d481d462e1@nixpkgs.nixlore.dev>
In-Reply-To: <442096@nixpkgs.nixlore.dev>
References: <442096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442096/commits/14d481d462e11be4249760f1f599e09fe5732627
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcbor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libcbor/package.nix b/pkgs/by-name/li/libcbor/package.nix
index a38b9cafac55..de1b0e883554 100644
--- a/pkgs/by-name/li/libcbor/package.nix
+++ b/pkgs/by-name/li/libcbor/package.nix
@@ -35,9 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmocka # cmake expects cmocka module
   ];
 
-  # BUILD file already exists in the source
-  # TODO: make unconditional on staging.
-  cmakeBuildDir = if stdenv.isDarwin then "build.dir" else null;
+  # BUILD file already exists in the source; this causes issues on
+  # case‐insensitive Darwin systems.
+  cmakeBuildDir = "build.dir";
 
   cmakeFlags =
     lib.optional finalAttrs.finalPackage.doCheck "-DWITH_TESTS=ON"
