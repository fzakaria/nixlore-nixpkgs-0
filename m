From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yggdrasil-ng: init at 0.1.4
Date: Mon, 13 Apr 2026 09:18:58 +0000
Message-ID: <509493.patch.4c33a30e6aa2@nixpkgs.nixlore.dev>
In-Reply-To: <509493@nixpkgs.nixlore.dev>
References: <509493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509493/commits/4c33a30e6aa2dd89f769473bb23409ae07d896c4
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/yggdrasil-ng/package.nix | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/yg/yggdrasil-ng/package.nix

diff --git a/pkgs/by-name/yg/yggdrasil-ng/package.nix b/pkgs/by-name/yg/yggdrasil-ng/package.nix
new file mode 100644
index 000000000000..dd4340d8a8d9
--- /dev/null
+++ b/pkgs/by-name/yg/yggdrasil-ng/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (oldAttrs: {
+  pname = "yggdrasil-ng";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "Revertron";
+    repo = "Yggdrasil-ng";
+    tag = "v${oldAttrs.version}";
+    hash = "sha256-AutOV1FXBeiG9CNoVSili3sF+QndZI2L7b72jdPOe5E=";
+  };
+
+  cargoHash = "sha256-9/whbfM5fMZT6COo2HvdCmeCFC93NI1GXhGNAAaTiLM=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    mainProgram = "telemt";
+    description = "Yggdrasil Network rewritten in Rust";
+    homepage = "https://github.com/Revertron/Yggdrasil-ng";
+    license = with lib.licenses; [ mpl20 ];
+    maintainers = with lib.maintainers; [ r4v3n6101 ];
+  };
+})
