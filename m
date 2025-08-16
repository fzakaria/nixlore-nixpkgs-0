From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termpicker: init at 1.5.2
Date: Sat, 16 Aug 2025 05:12:55 +0000
Message-ID: <434142.patch.0e5524818e4d@nixpkgs.nixlore.dev>
In-Reply-To: <434142@nixpkgs.nixlore.dev>
References: <434142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434142/commits/0e5524818e4db495610fdd7800dce73a11b3f8ef
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termpicker/package.nix | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/te/termpicker/package.nix

diff --git a/pkgs/by-name/te/termpicker/package.nix b/pkgs/by-name/te/termpicker/package.nix
new file mode 100644
index 000000000000..8203dfa52140
--- /dev/null
+++ b/pkgs/by-name/te/termpicker/package.nix
@@ -0,0 +1,62 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  makeBinaryWrapper,
+  nix-update-script,
+  stdenv,
+  versionCheckHook,
+  wl-clipboard,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "termpicker";
+  version = "1.5.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ChausseBenjamin";
+    repo = "termpicker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tUmd+GotimE8CrL6sJG7+uREnZAUsd2fEkH31575hFc=";
+  };
+
+  vendorHash = "sha256-M5YZaJdv9D8NkwD+T8tAtGH5P4IKcgjqpUoKVfLo+C0=";
+
+  excludedPackages = [ "internal/documentation" ];
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      go run ./internal/documentation
+      installManPage termpicker.1
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
+        --prefix PATH : ${lib.makeBinPath [ wl-clipboard ]}
+    '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Color picker for the terminal";
+    homepage = "https://github.com/ChausseBenjamin/termpicker";
+    changelog = "https://github.com/ChausseBenjamin/termpicker/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.beerware;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "termpicker";
+  };
+})
