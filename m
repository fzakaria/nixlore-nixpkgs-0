From: "misumisumi" <s.kobayashi@misumi-sumi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrc-get: add aws-lc to buildInputs
Date: Sun, 08 Nov 2026 18:48:42 +0000
Message-ID: <585045.patch.b3efc0c2b6be@nixpkgs.nixlore.dev>
In-Reply-To: <585045@nixpkgs.nixlore.dev>
References: <585045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585045/commits/b3efc0c2b6be128ab92f6e81281e091bbf7df4c2
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cargo setup hook sets AWS_LC_SYS_USE_SYSTEM=1, but aws-lc-sys 0.46.0
now fails with "requires a system-installed AWS-LC" instead of falling
back to a vendored build when none is found. Add aws-lc so pkg-config
can locate it, matching other packages that depend on aws-lc-sys.

Assisted-by: OpenCode (deepseek-v4.1-flash)
---
 pkgs/by-name/vr/vrc-get/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vr/vrc-get/package.nix b/pkgs/by-name/vr/vrc-get/package.nix
index 3b8ede7fda1b..d977f879e16f 100644
--- a/pkgs/by-name/vr/vrc-get/package.nix
+++ b/pkgs/by-name/vr/vrc-get/package.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   fetchCrate,
   installShellFiles,
   lib,
@@ -22,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
+  buildInputs = [ aws-lc ];
+
   cargoHash = "sha256-Yl7IM3zVZyqznXePPWZFrObky2vtZCULXaBK5ojKga4=";
 
   # Execute the resulting binary to generate shell completions, using emulation if necessary when cross-compiling.
