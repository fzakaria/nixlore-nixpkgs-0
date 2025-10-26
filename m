From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] servo: use unwrapped compiler
Date: Sun, 26 Oct 2025 08:52:41 +0000
Message-ID: <455758.patch.334f61e9961f@nixpkgs.nixlore.dev>
In-Reply-To: <455758@nixpkgs.nixlore.dev>
References: <455758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455758/commits/334f61e9961fa3aca1c0b1af389df04d979c440f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index c7801c7f0867..38053d55c02d 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -167,6 +167,11 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
   );
   env.NIX_LDFLAGS = lib.optionalString clangStdenv.hostPlatform.isDarwin "-L${lib.getLib clangStdenv.cc.libcxx}/lib";
 
+  makeFlags = lib.optionals clangStdenv.hostPlatform.isDarwin [
+    # use unwrapped compiler
+    "CC=${lib.getExe clangStdenv.cc.cc}"
+  ];
+
   # copy resources into `$out` to be used during runtime
   # link runtime libraries
   postFixup = ''
