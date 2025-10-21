From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firm: init at 0.5.0
Date: Tue, 21 Oct 2025 04:25:52 +0000
Message-ID: <454086.patch.a2b56b63692b@nixpkgs.nixlore.dev>
In-Reply-To: <454086@nixpkgs.nixlore.dev>
References: <454086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454086/commits/a2b56b63692b61eb6f09e58d63a768eb1e4dc587
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firm/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fi/firm/package.nix

diff --git a/pkgs/by-name/fi/firm/package.nix b/pkgs/by-name/fi/firm/package.nix
new file mode 100644
index 000000000000..aa44b96106a1
--- /dev/null
+++ b/pkgs/by-name/fi/firm/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "firm";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "42futures";
+    repo = "firm";
+    tag = finalAttrs.version;
+    hash = "sha256-kTmyAuz2Q6uvsDeCNbDcdq+D+JJQuH0S/oy0mUzV+Qs=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-ajR2NbNQy9ruTbDxSG9c8Y05Ck11zsbfepckiFyRKbc=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Text-based work management system for technologists";
+    homepage = "https://firm.42futures.com/";
+    changelog = "https://github.com/42futures/firm/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "firm";
+  };
+})
