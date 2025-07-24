From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phira-mp: init at 0.1.0-unstable-2025-06-10
Date: Thu, 24 Jul 2025 23:01:05 +0000
Message-ID: <428178.patch.20b47638b46c@nixpkgs.nixlore.dev>
In-Reply-To: <428178@nixpkgs.nixlore.dev>
References: <428178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428178/commits/20b47638b46c217d1b5feb6cbd80a420d9abddd0
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phira-mp/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ph/phira-mp/package.nix

diff --git a/pkgs/by-name/ph/phira-mp/package.nix b/pkgs/by-name/ph/phira-mp/package.nix
new file mode 100644
index 000000000000..4d9575ec71eb
--- /dev/null
+++ b/pkgs/by-name/ph/phira-mp/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "phira-mp";
+  # 0.1.0 does not build because the time crate is too old and is incompatible with Rust 1.80.0 or later.
+  version = "0.1.0-unstable-2025-06-10";
+
+  src = fetchFromGitHub {
+    owner = "TeamFlos";
+    repo = "phira-mp";
+    rev = "30b481117af8d17cbfcca88de460e4a407a4cb67";
+    hash = "sha256-oKQbym627+7ghD7LRI0PaYWzqIm8PinjmUgqlkvDKRA=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  cargoHash = "sha256-fkGB9qgOxroOjfQMwXfJqSVWB1S7T+ndYVYEmGrqtIs=";
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Multiplayer server for the rhythm game Phira";
+    homepage = "https://github.com/TeamFlos/phira-mp";
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    license = lib.licenses.unfree; # https://github.com/TeamFlos/phira-mp/issues/7
+    platforms = lib.platforms.unix;
+    mainProgram = "phira-mp-server";
+  };
+
+})
