From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buzz-cli: fix darwin UUID reproducibility
Date: Fri, 16 Oct 2026 01:03:26 +0000
Message-ID: <574661.patch.194baaaa51b9@nixpkgs.nixlore.dev>
In-Reply-To: <574661@nixpkgs.nixlore.dev>
References: <574661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574661/commits/194baaaa51b98dbc742950f2c2f043e14216a3e9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UUID change was triggered by ring debug info that included build paths.
---
 pkgs/by-name/bu/buzz-cli/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
index d7f0434fcf06..88349638da3f 100644
--- a/pkgs/by-name/bu/buzz-cli/package.nix
+++ b/pkgs/by-name/bu/buzz-cli/package.nix
@@ -26,10 +26,12 @@ rustPlatform.buildRustPackage {
   # reqwest initializes its rustls client in tests and needs a CA bundle.
   nativeCheckInputs = [ cacert ];
 
-  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) {
-    # Avoid nondeterministic LC_UUIDs emitted by ld64 on arm64.
-    RUSTFLAGS = "-C link-arg=-Wl,-no_uuid";
-  };
+  # Make darwin builds reproducible by disabling debug symbols in ring.
+  # See: https://github.com/briansmith/ring/pull/2881
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace "$cargoDepsCopy"/source-registry-*/ring-0.17.14/build.rs \
+      --replace-fail 'c.flag("-gfull")' 'c.flag("-g0")'
+  '';
 
   preBuild = ''
     # Remap transient Nix build paths for reproducible output.
