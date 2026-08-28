From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/82] mitscheme: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:43 +0000
Message-ID: <557451.patch.0706a24d11d0@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/0706a24d11d06f9536ae573f5159ca328253f077
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344290710

_POSIX_C_SOURCE is defined in an already imported glibc header. Since
that's used to enable newer C extensions and the code is still building
fine, we're just removing the definition from the package's source-code.
---
 pkgs/by-name/mi/mitscheme/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mi/mitscheme/package.nix b/pkgs/by-name/mi/mitscheme/package.nix
index 8f311d6c15ce..b0be6a25077b 100644
--- a/pkgs/by-name/mi/mitscheme/package.nix
+++ b/pkgs/by-name/mi/mitscheme/package.nix
@@ -44,6 +44,11 @@ stdenv.mkDerivation {
         sha256 = "035f92vni0vqmgj9hq2i7vwasz7crx52wll4823vhfkm1qdv5ywc";
       };
 
+  postPatch = ''
+    substituteInPlace "src/microcode/chacha.i" \
+      --replace-fail "#define	_POSIX_C_SOURCE	200809L" ""
+  '';
+
   patches = [
     (fetchDebianPatch {
       pname = "mit-scheme";
