From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdserve: init at 0.4.0
Date: Mon, 29 Sep 2025 03:13:30 +0000
Message-ID: <447058.patch.85172a306bff@nixpkgs.nixlore.dev>
In-Reply-To: <447058@nixpkgs.nixlore.dev>
References: <447058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447058/commits/85172a306bff0e13b619f0ee759ddcfc01de1c31
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdserve/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/md/mdserve/package.nix

diff --git a/pkgs/by-name/md/mdserve/package.nix b/pkgs/by-name/md/mdserve/package.nix
new file mode 100644
index 000000000000..bb56674ce6df
--- /dev/null
+++ b/pkgs/by-name/md/mdserve/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdserve";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "jfernandez";
+    repo = "mdserve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OCdWoQzmCvKo8EfLAczBud1FfY3vRMk7mivjhsqE840=";
+  };
+
+  cargoHash = "sha256-7J+a3Yt5sLtZb6xfWLS/eZXZtZRmeXmTqUcPKXqtOLY=";
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # times out on darwin during nixpkgs-review
+    "--skip test_file_modification_updates_via_websocket"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast markdown preview server with live reload and theme support";
+    homepage = "https://github.com/jfernandez/mdserve";
+    changelog = "https://github.com/jfernandez/mdserve/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vinnymeller ];
+    mainProgram = "mdserve";
+  };
+})
