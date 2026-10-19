From: "lanovets" <lanovets@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rust-paddle-ocr: remove
Date: Mon, 19 Oct 2026 08:30:11 +0000
Message-ID: <575881.patch.b652aa75527d@nixpkgs.nixlore.dev>
In-Reply-To: <575881@nixpkgs.nixlore.dev>
References: <575881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575881/commits/b652aa75527d16560cc2c9d0d306402f304bf980
X-GitHub-Login: lanovets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken and unmaintained upstream: the repository was renamed to
zibo-chen/ocr-rs and is now a library only. Its CLI successor is
packaged as newbee-ocr in the next commit.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ru/rust-paddle-ocr/package.nix | 38 ---------------------
 1 file changed, 38 deletions(-)
 delete mode 100644 pkgs/by-name/ru/rust-paddle-ocr/package.nix

diff --git a/pkgs/by-name/ru/rust-paddle-ocr/package.nix b/pkgs/by-name/ru/rust-paddle-ocr/package.nix
deleted file mode 100644
index a683d19eae39..000000000000
--- a/pkgs/by-name/ru/rust-paddle-ocr/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  cmake,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "rust-paddle-ocr";
-  version = "1.4.2";
-
-  src = fetchFromGitHub {
-    owner = "zibo-chen";
-    repo = "rust-paddle-ocr";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-sDr7oTt9m02u52tuZzuSqKO8s4rIdhMRirzif8Lp2+g=";
-  };
-
-  cargoHash = "sha256-fNtKnAPcJrjnbl7wqn+iDmf/HRQzex1oCfY3h11rrSM=";
-
-  buildFeatures = [ "v5" ];
-
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
-    cmake
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Lightweight and efficient OCR";
-    homepage = "https://github.com/zibo-chen/rust-paddle-ocr";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ linsui ];
-    mainProgram = "ocr";
-  };
-})
