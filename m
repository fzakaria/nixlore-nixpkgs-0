From: "Joe Schmitt" <dev@joe.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pj: init at 1.11.0
Date: Sun, 08 Feb 2026 19:53:22 +0000
Message-ID: <488434.patch.71ae0ad107dc@nixpkgs.nixlore.dev>
In-Reply-To: <488434@nixpkgs.nixlore.dev>
References: <488434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488434/commits/71ae0ad107dce3d8e919b0a318e2b1bda69dee84
X-GitHub-Login: josephschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pj/pj/package.nix | 42 ++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pj/pj/package.nix

diff --git a/pkgs/by-name/pj/pj/package.nix b/pkgs/by-name/pj/pj/package.nix
new file mode 100644
index 000000000000..85fed2eee9c1
--- /dev/null
+++ b/pkgs/by-name/pj/pj/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pj";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "josephschmitt";
+    repo = "pj";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xorBRRiG4mcXf0QtsYnEkNnEjyTemfNrpkK/aEbkOjQ=";
+  };
+
+  vendorHash = "sha256-rya2afSV9Y1hmUZU0wyR9NETBl3TXD/OTHv0zvVl8v8=";
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast project directory finder that searches filesystems for git repositories";
+    homepage = "https://github.com/josephschmitt/pj";
+    changelog = "https://github.com/josephschmitt/pj/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ josephschmitt ];
+    mainProgram = "pj";
+  };
+})
