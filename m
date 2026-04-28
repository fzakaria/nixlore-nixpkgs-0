From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: solder at 0.2.0
Date: Tue, 28 Apr 2026 03:10:31 +0000
Message-ID: <514302.patch.614c18c36237@nixpkgs.nixlore.dev>
In-Reply-To: <514302@nixpkgs.nixlore.dev>
References: <514302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514302/commits/614c18c362371f3105afedd18447de4f8afde076
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solder/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/so/solder/package.nix

diff --git a/pkgs/by-name/so/solder/package.nix b/pkgs/by-name/so/solder/package.nix
new file mode 100644
index 000000000000..522bd5f19161
--- /dev/null
+++ b/pkgs/by-name/so/solder/package.nix
@@ -0,0 +1,37 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "solder";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fossable";
+    repo = "solder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N1nggPClY4PjhvsgEQV+AVL8Ri74eXz1p/GFCPu+cbc=";
+  };
+
+  cargoHash = "sha256-au9bo7llYS8PiZvfNDC6w7HsURShKwBW9HUm12qUY30=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "solder";
+    description = "Fuse shared libraries into ELFs";
+    homepage = "https://github.com/fossable/solder";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cilki ];
+  };
+})
