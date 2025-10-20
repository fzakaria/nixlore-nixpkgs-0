From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glang: init at 0.2.0
Date: Mon, 20 Oct 2025 06:38:10 +0000
Message-ID: <453737.patch.a49f727233c7@nixpkgs.nixlore.dev>
In-Reply-To: <453737@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737/commits/a49f727233c74db9c98aab0ab1747240eb23ee9c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glang/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gl/glang/package.nix

diff --git a/pkgs/by-name/gl/glang/package.nix b/pkgs/by-name/gl/glang/package.nix
new file mode 100644
index 000000000000..57621dad94bf
--- /dev/null
+++ b/pkgs/by-name/gl/glang/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "glang";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "george-language";
+    repo = "glang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M7A3fydw++etKqgETIZ41t63LkiTz09Lsyy7aiwcW/E=";
+  };
+
+  cargoHash = "sha256-8NiJOTj6a/ZbT2LVy+GQ0XhTCodKHoTdHWSXZ9bNfY8=";
+
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  # On every start glang creates ~/.glang and downloads glang-lib unless its
+  # registry already lists it.  Add a stub entry so the check works offline
+  # and in the Darwin sandbox.
+  preVersionCheck = ''
+    mkdir -p "$HOME/.glang"
+    echo '{"packages": {"lib": {}}}' > "$HOME/.glang/packages.json"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dog-themed interpreted language for beginners";
+    homepage = "https://george-language.github.io/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "glang";
+  };
+})
