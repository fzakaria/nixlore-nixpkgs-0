From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cordyceps: init at 0.8.0
Date: Thu, 02 Oct 2025 04:18:42 +0000
Message-ID: <447896.patch.102c04b578b6@nixpkgs.nixlore.dev>
In-Reply-To: <447896@nixpkgs.nixlore.dev>
References: <447896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447896/commits/102c04b578b69f421e01e18261ed00556df88edf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cordyceps/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/co/cordyceps/package.nix

diff --git a/pkgs/by-name/co/cordyceps/package.nix b/pkgs/by-name/co/cordyceps/package.nix
new file mode 100644
index 000000000000..89c666188eef
--- /dev/null
+++ b/pkgs/by-name/co/cordyceps/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cordyceps";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "lopes";
+    repo = "cordyceps";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fdBYjK9TyLnAWZp9oggOsPPEIs0qwrdS747RVczm+ZY=";
+  };
+
+  cargoHash = "sha256-KweJ+TObEWdiIKhacYj2XD9yNS19o2hB/rKu3QOqpe8=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Learn ransomware mechanics";
+    homepage = "https://github.com/lopes/cordyceps";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "cordyceps";
+  };
+})
