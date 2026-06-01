From: "Niklas Halonen" <niklas.halonen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] leangz: init at 0.1.19
Date: Mon, 01 Jun 2026 13:02:33 +0000
Message-ID: <526718.patch.393875874ee8@nixpkgs.nixlore.dev>
In-Reply-To: <526718@nixpkgs.nixlore.dev>
References: <526718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526718/commits/393875874ee8c5aec628abf94e07fb0702351b84
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leangz/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/le/leangz/package.nix

diff --git a/pkgs/by-name/le/leangz/package.nix b/pkgs/by-name/le/leangz/package.nix
new file mode 100644
index 000000000000..5af5edd28e53
--- /dev/null
+++ b/pkgs/by-name/le/leangz/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "leangz";
+  version = "0.1.19"; # Should match LEANTAR_VERSION in leanprover/lean4/CMakeLists.txt
+
+  src = fetchFromGitHub {
+    owner = "digama0";
+    repo = "leangz";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kDvaydStWiJYCmKjoU39tuOQHNw5Zo577GeAvlENO2o=";
+  };
+
+  cargoHash = "sha256-n3iqdRbXcSsCL+8/vDcdOXwnbU9k7DTSKR14gZ4Zlxg=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Lean 4 .olean file (de)compressor";
+    homepage = "https://github.com/digama0/leangz";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ niklashh ];
+  };
+})
