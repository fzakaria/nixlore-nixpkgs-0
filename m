From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bazel-diff: init at 46.1.0
Date: Mon, 14 Sep 2026 19:22:57 +0000
Message-ID: <563301.patch.0f62cfee1b99@nixpkgs.nixlore.dev>
In-Reply-To: <563301@nixpkgs.nixlore.dev>
References: <563301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563301/commits/0f62cfee1b99c9b871f0cb1bbe2928fa74df564c
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel-diff/package.nix | 63 ++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ba/bazel-diff/package.nix

diff --git a/pkgs/by-name/ba/bazel-diff/package.nix b/pkgs/by-name/ba/bazel-diff/package.nix
new file mode 100644
index 000000000000..57de790eee64
--- /dev/null
+++ b/pkgs/by-name/ba/bazel-diff/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  buildPackages,
+  gitMinimal,
+  protobuf,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bazel-diff";
+  version = "46.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Tinder";
+    repo = "bazel-diff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eDjpBRkCRdITme3JIPeaPKq7tyzLaXkE01xy0WJLwYE=";
+  };
+
+  cargoHash = "sha256-81laUoduvxYHF9+w+kvS7AKv7/5xhm2ONOHuCOGLqJU=";
+
+  postPatch = ''
+    sed -i '0,/^version =/s/^version = .*/version = "${finalAttrs.version}"/' Cargo.toml
+  '';
+
+  cargoTestFlags = [
+    "--lib"
+    "--bin=bazel-diff"
+  ];
+
+  nativeBuildInputs = [
+    protobuf
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  env.PROTOC = lib.getExe buildPackages.protobuf;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Determine impacted Bazel targets between two revisions";
+    homepage = "https://github.com/Tinder/bazel-diff";
+    changelog = "https://github.com/Tinder/bazel-diff/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      dreamingcodes
+      water-sucks
+    ];
+    mainProgram = "bazel-diff";
+  };
+})
