From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] liblsl: add __structuredAttrs, strictDeps, separateDebugInfo
Date: Sun, 28 Jun 2026 07:13:59 +0000
Message-ID: <536218.patch.70a63174ed4a@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/70a63174ed4a171a45c21dc58392e723aeaf9527
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index ea90aef33061..94f4694a873a 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [ "-DLSL_UNIXFOLDERS=ON" ];
