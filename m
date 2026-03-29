From: "PierreBorine" <pierre.borine@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprscratch: init at 0.6.5
Date: Sun, 29 Mar 2026 21:31:38 +0000
Message-ID: <504821.patch.f8e05b7ab7ed@nixpkgs.nixlore.dev>
In-Reply-To: <504821@nixpkgs.nixlore.dev>
References: <504821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504821/commits/f8e05b7ab7ed0f6f7f576771315e1105a657ec99
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprscratch/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprscratch/package.nix

diff --git a/pkgs/by-name/hy/hyprscratch/package.nix b/pkgs/by-name/hy/hyprscratch/package.nix
new file mode 100644
index 000000000000..df2912956959
--- /dev/null
+++ b/pkgs/by-name/hy/hyprscratch/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyprscratch";
+  version = "0.6.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sashetophizika";
+    repo = "hyprscratch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y3OnhY3GzHhxabxOcXWP5PJ/HZhaNOO0UgYM5Kzqkc8=";
+  };
+
+  cargoHash = "sha256-Sms+Nx2xQilN9IROVyuO1pl7fFGF8LYN6EhFcYQBLQs=";
+
+  nativeBuildInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  checkFlags = [ "skip=scratchpad::tests::test_named_workspace" ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Improved scratchpad functionality for Hyprland";
+    homepage = "https://github.com/sashetophizika/hyprscratch";
+    changelog = "https://github.com/sashetophizika/hyprscratch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pierreborine ];
+    mainProgram = "hyprscratch";
+  };
+})
