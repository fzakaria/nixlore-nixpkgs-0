From: "mudmaster556" <channelholder2308@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asphalt: init at 2.0.2
Date: Fri, 03 Apr 2026 21:04:16 +0000
Message-ID: <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
In-Reply-To: <506404@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404/commits/2d69846ce83bd9360deffbaf4eaa3154a17cfbab
X-GitHub-Login: mudmaster556
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asphalt/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/as/asphalt/package.nix

diff --git a/pkgs/by-name/as/asphalt/package.nix b/pkgs/by-name/as/asphalt/package.nix
new file mode 100644
index 000000000000..d67b1d2dca04
--- /dev/null
+++ b/pkgs/by-name/as/asphalt/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cacert,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "asphalt";
+  version = "2.0.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jackTabsCode";
+    repo = "asphalt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1SYRjKPYkQaCntsKiiMg0v4kzxnQ6Pns6fk5cO1ImVA=";
+  };
+
+  cargoHash = "sha256-R4pNHy/4BmmbKzuYWM31Iih626AL46lLe1BY3d57FZI=";
+
+  # reqwest/rustls refuses to build a client without a CA bundle.
+  nativeCheckInputs = [ cacert ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Assets-as-files tool for Roblox";
+    longDescription = ''
+      Asphalt is a command line tool used to upload assets to Roblox
+      and easily reference them in code.  It's a modern alternative to
+      [Tarmac](https://github.com/Roblox/Tarmac).
+    '';
+    homepage = "https://github.com/jackTabsCode/asphalt";
+    changelog = "https://github.com/jackTabsCode/asphalt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "asphalt";
+    maintainers = with lib.maintainers; [ mudmaster556 ];
+  };
+})
