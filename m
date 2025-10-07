From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic: fix install step on Darwin
Date: Tue, 07 Oct 2025 19:35:11 +0000
Message-ID: <449620.patch.f80e3942a3d4@nixpkgs.nixlore.dev>
In-Reply-To: <449620@nixpkgs.nixlore.dev>
References: <449620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449620/commits/f80e3942a3d4763e6ca8cd444d299d642a530935
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/so/sonic/package.nix b/pkgs/by-name/so/sonic/package.nix
index b40c7b55a9dd..9c656eb04436 100644
--- a/pkgs/by-name/so/sonic/package.nix
+++ b/pkgs/by-name/so/sonic/package.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation {
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Ensure that there is enough space for the `install_names_tool` to update
+    # the install name of the output library.
+    NIX_LDFLAGS = "-headerpad_max_install_names";
+  };
+
   nativeBuildInputs = [ installShellFiles ];
 
   buildInputs = [ fftw ];
