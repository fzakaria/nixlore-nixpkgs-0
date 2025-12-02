From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] workset: init at 0.2.1
Date: Tue, 02 Dec 2025 21:51:07 +0000
Message-ID: <467283.patch.8df9ab7ee35d@nixpkgs.nixlore.dev>
In-Reply-To: <467283@nixpkgs.nixlore.dev>
References: <467283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467283/commits/8df9ab7ee35d2318b36ac4329516eb16961732a0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workset/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/wo/workset/package.nix

diff --git a/pkgs/by-name/wo/workset/package.nix b/pkgs/by-name/wo/workset/package.nix
new file mode 100644
index 000000000000..78f18ad21b8b
--- /dev/null
+++ b/pkgs/by-name/wo/workset/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  versionCheckHook,
+  pkg-config,
+  nix-update-script,
+  git,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "workset";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "fossable";
+    repo = "workset";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aLSpgxTnyloMbCAIf2Uk9w0niJcJ2XZvcIl+T8Dq40U=";
+  };
+
+  cargoHash = "sha256-5bOWtKpC4ZtU5gMvwErd7Xqy+awjp7QlnQIFQ+eHGoA=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  nativeCheckInputs = [ git ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "workset";
+    description = "Manage git repos with working sets";
+    homepage = "https://github.com/fossable/workset";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cilki ];
+  };
+})
