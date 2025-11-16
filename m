From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libamplsolver: fix build on aarch64-darwin
Date: Sun, 16 Nov 2025 15:59:59 +0000
Message-ID: <462284.patch.a574d9963e2b@nixpkgs.nixlore.dev>
In-Reply-To: <462284@nixpkgs.nixlore.dev>
References: <462284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462284/commits/a574d9963e2b06b0c7d4be50563bec1198ff87b6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libamplsolver/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libamplsolver/package.nix b/pkgs/by-name/li/libamplsolver/package.nix
index 3ad35f748471..62fd07444840 100644
--- a/pkgs/by-name/li/libamplsolver/package.nix
+++ b/pkgs/by-name/li/libamplsolver/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation {
     })
   ];
 
+  # Allow install_name_tool rewrite paths on darwin.
+  #   error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/...-libamplsolver-.../lib/libamplsolver.dylib (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
+  NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+
   installPhase = ''
     runHook preInstall
     pushd sys.$(uname -m).$(uname -s)
