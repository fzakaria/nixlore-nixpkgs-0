From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lpx: init at 0.1.0
Date: Thu, 26 Mar 2026 17:42:04 +0000
Message-ID: <503806.patch.dcf1fb4215e6@nixpkgs.nixlore.dev>
In-Reply-To: <503806@nixpkgs.nixlore.dev>
References: <503806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503806/commits/dcf1fb4215e6782a917afaac868751f1488037e8
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpx/package.nix | 35 +++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/lp/lpx/package.nix

diff --git a/pkgs/by-name/lp/lpx/package.nix b/pkgs/by-name/lp/lpx/package.nix
new file mode 100644
index 000000000000..aa9d73e95869
--- /dev/null
+++ b/pkgs/by-name/lp/lpx/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lpx";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "lusingander";
+    repo = "lpx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YFMGj+1WvYHWTzxtssS0PCH/1y+m+Qf5KsUuW4ETYt0=";
+  };
+
+  cargoHash = "sha256-iIAy3E4mn/AwmjMy7UnRhcsyVx7Wr+PrTTHibxMh/y0=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal Animated GIF Viewer";
+    homepage = "https://github.com/lusingander/lpx";
+    changelog = "https://github.com/lusingander/lpx/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "lpx";
+  };
+})
