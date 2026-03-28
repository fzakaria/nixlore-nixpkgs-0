From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base91: init at 0.2.1
Date: Sat, 28 Mar 2026 21:14:25 +0000
Message-ID: <504496.patch.2f83104075cc@nixpkgs.nixlore.dev>
In-Reply-To: <504496@nixpkgs.nixlore.dev>
References: <504496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504496/commits/2f83104075cc8f0a0d78d45f3d94a0ae2993941f
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base91/package.nix | 60 ++++++++++++++++++------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
index 7acf2197edf8..857874809d44 100644
--- a/pkgs/by-name/ba/base91/package.nix
+++ b/pkgs/by-name/ba/base91/package.nix
@@ -1,38 +1,50 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
+  installShellFiles,
+  rustPlatform,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "base91";
-  version = "0.1.0";
+rustPlatform.buildRustPackage rec {
+  pname   = "base91";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "douzebis";
-    repo = "base91";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Lx569OtNU0z884763FSByH0yXIq6GzeXyp5NVvMejco="; # update as needed
+    repo  = "base91";
+    rev   = "v${version}";
+    hash  = "sha256-S5gWC2SmN5lAjfFGK0z31ZL//pRXQG2qLk3RMnzuiys=";
   };
 
-  makeFlags = [
-    "CC=cc"
-    "-C"
-    "src"
-    "all"
-  ];
-  installFlags = [
-    "-C"
-    "src"
-    "install"
-    "prefix=$(out)"
-  ];
+  sourceRoot = "${src.name}/rust";
+
+  cargoHash = "sha256-Xxph31cpLJjHA3EzU0541FM0IIkCTA9HHpWM8IiXHkQ=";
+
+  cargoExtraArgs = "-p base91-cli";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    ln -s base91 $out/bin/b91enc
+    ln -s base91 $out/bin/b91dec
+
+    out_dir=$(find . -path "*/build/base91-cli-*/out" -maxdepth 6 | head -1)
+    if [ -n "$out_dir" ]; then
+      install -Dm444 "$out_dir/base91.1" $out/share/man/man1/base91.1
+      installShellCompletion --cmd base91 \
+        --bash "$out_dir/base91.bash" \
+        --zsh  "$out_dir/_base91" \
+        --fish "$out_dir/base91.fish"
+    fi
+  '';
 
   meta = {
-    description = "CLI tool for encoding binary data as ASCII characters";
-    homepage = "https://github.com/douzebis/base91";
-    license = lib.licenses.mit;
+    description = "basE91 binary-to-text encoder/decoder";
+    homepage    = "https://github.com/douzebis/base91";
+    changelog   = "https://github.com/douzebis/base91/blob/v${version}/CHANGELOG.md";
+    license     = lib.licenses.mit;
     maintainers = with lib.maintainers; [ douzebis ];
-    platforms = lib.platforms.unix;
+    mainProgram = "base91";
+    platforms   = lib.platforms.unix;
   };
-})
+}
