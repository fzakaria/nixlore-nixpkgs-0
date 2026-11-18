From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadical: don't leak build date or build host kernel version
Date: Wed, 18 Nov 2026 01:53:48 +0000
Message-ID: <589724.patch.fd96e3430e2d@nixpkgs.nixlore.dev>
In-Reply-To: <589724@nixpkgs.nixlore.dev>
References: <589724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589724/commits/fd96e3430e2dc9e57ade73695d9130a4b473f363
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadical/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cadical/package.nix b/pkgs/by-name/ca/cadical/package.nix
index 96af0533fea1..e82ac2a70102 100644
--- a/pkgs/by-name/ca/cadical/package.nix
+++ b/pkgs/by-name/ca/cadical/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     # copyPkgconfigItems will substitute these in the pkg-config file
     includedir = "${placeholder "dev"}/include";
     libdir = "${placeholder "lib"}/lib";
+
+    # do not include build information (for reproducibility)
+    CXXFLAGS = toString [ "-DNBUILD" ];
   };
 
   enableParallelBuilding = true;
