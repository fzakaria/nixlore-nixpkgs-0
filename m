From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-paddle-ocr: init at 1.4.2
Date: Wed, 26 Nov 2025 21:13:40 +0000
Message-ID: <465378.patch.4f61f9157338@nixpkgs.nixlore.dev>
In-Reply-To: <465378@nixpkgs.nixlore.dev>
References: <465378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465378/commits/4f61f9157338716d726e21053aaacd60857c1203
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-paddle-ocr/package.nix | 38 +++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-paddle-ocr/package.nix

diff --git a/pkgs/by-name/ru/rust-paddle-ocr/package.nix b/pkgs/by-name/ru/rust-paddle-ocr/package.nix
new file mode 100644
index 000000000000..a683d19eae39
--- /dev/null
+++ b/pkgs/by-name/ru/rust-paddle-ocr/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rust-paddle-ocr";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "zibo-chen";
+    repo = "rust-paddle-ocr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sDr7oTt9m02u52tuZzuSqKO8s4rIdhMRirzif8Lp2+g=";
+  };
+
+  cargoHash = "sha256-fNtKnAPcJrjnbl7wqn+iDmf/HRQzex1oCfY3h11rrSM=";
+
+  buildFeatures = [ "v5" ];
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    cmake
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight and efficient OCR";
+    homepage = "https://github.com/zibo-chen/rust-paddle-ocr";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ linsui ];
+    mainProgram = "ocr";
+  };
+})
