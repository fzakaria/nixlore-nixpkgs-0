From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reddix: init at 0.2.9
Date: Sun, 09 Nov 2025 08:13:53 +0000
Message-ID: <459997.patch.d829874e1f5e@nixpkgs.nixlore.dev>
In-Reply-To: <459997@nixpkgs.nixlore.dev>
References: <459997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459997/commits/d829874e1f5e806e648f8c02e51ef1ce03944463
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reddix/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/re/reddix/package.nix

diff --git a/pkgs/by-name/re/reddix/package.nix b/pkgs/by-name/re/reddix/package.nix
new file mode 100644
index 000000000000..e4ef6e91b552
--- /dev/null
+++ b/pkgs/by-name/re/reddix/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "reddix";
+  version = "0.2.9";
+
+  src = fetchFromGitHub {
+    owner = "ck-zhang";
+    repo = "reddix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4MKRzqsTJxtiAGCvQdAAIMbAcXKwkIth1g1uvQuGXso=";
+  };
+
+  cargoHash = "sha256-4R27KeXu7nRA7A7GLbhIf+j5RKnOrOoysoUcZH053ns=";
+
+  checkFlags = [
+    # Always pass on local but fail on ofborg
+    # Might be a race between load_defaults_without_files and env_overrides
+    "--skip=config::tests::load_defaults_without_files"
+  ];
+
+  meta = {
+    description = "Reddit, refined for the terminal";
+    homepage = "https://github.com/ck-zhang/reddix";
+    changelog = "https://github.com/ck-zhang/reddix/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "reddix";
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+})
