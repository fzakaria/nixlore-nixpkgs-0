From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucky-commit: fix build on aarch64-darwin
Date: Sun, 01 Mar 2026 19:43:30 +0000
Message-ID: <495593.patch.520693dd32cd@nixpkgs.nixlore.dev>
In-Reply-To: <495593@nixpkgs.nixlore.dev>
References: <495593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495593/commits/520693dd32cdc78386c4970b2f2eb06ad9dddb61
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucky-commit/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lu/lucky-commit/package.nix b/pkgs/by-name/lu/lucky-commit/package.nix
index 99fef8610c6a..ab5adb72164d 100644
--- a/pkgs/by-name/lu/lucky-commit/package.nix
+++ b/pkgs/by-name/lu/lucky-commit/package.nix
@@ -20,6 +20,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-zuWPkaYltxOOLaR6NTVkf1WbKzUQByml45jNL+e5UJ0=";
 
+  # LLVM Apple assembler rejects `:lo12:` combined with `@PAGEOFF`.
+  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    substituteInPlace "$cargoDepsCopy"/sha1-asm-*/src/aarch64_apple.S \
+      --replace-fail "#:lo12:.K0@PAGEOFF" ".K0@PAGEOFF" \
+      --replace-fail "#:lo12:.K1@PAGEOFF" ".K1@PAGEOFF" \
+      --replace-fail "#:lo12:.K2@PAGEOFF" ".K2@PAGEOFF" \
+      --replace-fail "#:lo12:.K3@PAGEOFF" ".K3@PAGEOFF"
+  '';
+
   buildInputs = lib.optional (withOpenCL && (!stdenv.hostPlatform.isDarwin)) ocl-icd;
 
   buildNoDefaultFeatures = !withOpenCL;
