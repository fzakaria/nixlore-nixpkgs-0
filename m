From: "idkdontaskm3" <idkdontaskm3@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blindfold: init at 1.1.0
Date: Sat, 29 Aug 2026 15:19:31 +0000
Message-ID: <557724.patch.338092ed31da@nixpkgs.nixlore.dev>
In-Reply-To: <557724@nixpkgs.nixlore.dev>
References: <557724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557724/commits/338092ed31da3c1fcc3eff6d176bf0a0db5a7969
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blindfold/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/bl/blindfold/package.nix

diff --git a/pkgs/by-name/bl/blindfold/package.nix b/pkgs/by-name/bl/blindfold/package.nix
new file mode 100644
index 000000000000..9dacff225e6e
--- /dev/null
+++ b/pkgs/by-name/bl/blindfold/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "blindfold";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Eoin-McMahon";
+    repo = "blindfold";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-faSuaeOlFu7cw6WJxsHn/dQOfIzvxJNIadacgTfan7w=";
+  };
+
+  cargoHash = "sha256-Wwpl1U96CYt5WDEaiibP/ZiJyDDaPfrd1g8/qFOENDg=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "A simple and lightwheight .gitignore generator";
+    mainProgram = "blindfold";
+    maintainers = with lib.maintainers; [ idkdontaskm3 ];
+    license = with lib.licenses; [ mit ];
+  };
+})
