From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] september: init at 0.4.1
Date: Thu, 09 Jul 2026 23:47:34 +0000
Message-ID: <540145.patch.a9c78bf4da7b@nixpkgs.nixlore.dev>
In-Reply-To: <540145@nixpkgs.nixlore.dev>
References: <540145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540145/commits/a9c78bf4da7bedf23ba44c63b9aa1fb5035d8018
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/september/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/se/september/package.nix

diff --git a/pkgs/by-name/se/september/package.nix b/pkgs/by-name/se/september/package.nix
new file mode 100644
index 000000000000..0ba2ffa37479
--- /dev/null
+++ b/pkgs/by-name/se/september/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  zstd,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "september";
+  version = "0.4.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gemrest";
+    repo = "september";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-45xxiz93UhCCJFr3s0+Sgl4LMrUvRbMums1ZNngA1AY=";
+  };
+
+  cargoHash = "sha256-rpMnRx4/LdsVjAteY2LFm2j94XjneZ5E6c+pgZXOOr8=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple & Efficient Gemini-to-HTTP Proxy";
+    homepage = "https://github.com/gemrest/september";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mjm ];
+    mainProgram = "september";
+  };
+})
