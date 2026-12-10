From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpgate: 0.30.6 -> 0.32.0
Date: Thu, 10 Dec 2026 04:06:08 +0000
Message-ID: <600143.patch.9a79e0f307ea@nixpkgs.nixlore.dev>
In-Reply-To: <600143@nixpkgs.nixlore.dev>
References: <600143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600143/commits/9a79e0f307ea0c984480e10315b144d6f6d62e8a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a70332af0b6a8cf366ad0493288a0f738827d1c)
---
 pkgs/by-name/wa/warpgate/package.nix        | 11 ++++---
 pkgs/by-name/wa/warpgate/rustc-compat.patch | 36 +++++++++++++++++++++
 2 files changed, 43 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/wa/warpgate/rustc-compat.patch

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index f063b1deb73e..78372a8b5d46 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (
         ./web-ui-package-json.patch
       ];
 
-      npmDepsHash = "sha256-jeNoQ884pv3mfigZ7srLSVMFbvE04zXd/2XxqN5t0LI=";
+      npmDepsHash = "sha256-e81IWZoxLU437Km3Qzqi7UoEok6T0daaUQk6AmmC7mI=";
 
       nativeBuildInputs = [ openapi-generator-cli ];
 
@@ -41,25 +41,28 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "warpgate";
-    version = "0.30.6";
+    version = "0.32.0";
 
     src = fetchFromGitHub {
       owner = "warp-tech";
       repo = "warpgate";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-XZr/Ikqhr7j27aJlIWp6J7PWxHb9MuIPM/KzoudI51g=";
+      hash = "sha256-T4IfRoofoZc8WfeR3xOiJUQ4wiKZqYM3zZEUX2DejrY=";
     };
 
-    cargoHash = "sha256-ok5cIjoVlUEm0aMvFoiXaFFkegtlQfOusgQxyEv0R5E=";
+    cargoHash = "sha256-wP+NJ54PeiALALKaZtJgTY6/AuSOupJYK1zMWuBGdiw=";
 
     patches = [
       (replaceVars ./hardcode-version.patch { inherit (finalAttrs) version; })
+      ./rustc-compat.patch
     ];
 
     env = {
       # uses nightly feature: gethostname, once_cell_try
       RUSTC_BOOTSTRAP = true;
       RUSTFLAGS = "--cfg tokio_unstable";
+      # trim-paths is still unstable in cargo; must be the string "true"
+      CARGO_UNSTABLE_TRIM_PATHS = "true";
     };
 
     nativeBuildInputs = lib.optional withRDPLegacyTLSBackend perl;
diff --git a/pkgs/by-name/wa/warpgate/rustc-compat.patch b/pkgs/by-name/wa/warpgate/rustc-compat.patch
new file mode 100644
index 000000000000..109fcce057e6
--- /dev/null
+++ b/pkgs/by-name/wa/warpgate/rustc-compat.patch
@@ -0,0 +1,36 @@
+diff --git a/warpgate-desktop-ui/src/lib.rs b/warpgate-desktop-ui/src/lib.rs
+index 2388fd1..5cf89df 100644
+--- a/warpgate-desktop-ui/src/lib.rs
++++ b/warpgate-desktop-ui/src/lib.rs
+@@ -135,19 +135,19 @@ fn render(screen: Screen, tick: u64, text: &str, boxes: Option<CharBoxes>) -> Ve
+         .max(0);
+     Image::new(image, Point::new(x0, logo_y))
+         .draw(&mut fb)
+-        .into_ok();
++        .unwrap_or_else(|e| match e {});
+ 
+     bouncy_ball::bouncy_ball(tick, cx, cy)
+         .into_styled(PrimitiveStyle::with_fill(FG))
+         .draw(&mut fb)
+-        .into_ok();
++        .unwrap_or_else(|e| match e {});
+ 
+     let style = MonoTextStyle::new(&FONT_10X20, FG);
+     let mut y = cy + 88;
+     for line in text.split('\n') {
+         Text::with_alignment(line, Point::new(cx, y), style, Alignment::Center)
+             .draw(&mut fb)
+-            .into_ok();
++            .unwrap_or_else(|e| match e {});
+         y += 26;
+     }
+ 
+diff --git a/warpgate-protocol-vnc/src/lib.rs b/warpgate-protocol-vnc/src/lib.rs
+index 047e7c6..20ed69c 100644
+--- a/warpgate-protocol-vnc/src/lib.rs
++++ b/warpgate-protocol-vnc/src/lib.rs
+@@ -1,3 +1,4 @@
++#![feature(slice_split_once)]
+ #![recursion_limit = "256"]
+ use std::fmt::Debug;
+ 
