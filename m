From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mssqlhound: init at 2.0.4
Date: Sun, 23 Aug 2026 16:34:09 +0000
Message-ID: <555792.patch.e42482beefb6@nixpkgs.nixlore.dev>
In-Reply-To: <555792@nixpkgs.nixlore.dev>
References: <555792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555792/commits/e42482beefb6e6d4c573c151d778e7182525c0c2
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mssqlhound/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ms/mssqlhound/package.nix

diff --git a/pkgs/by-name/ms/mssqlhound/package.nix b/pkgs/by-name/ms/mssqlhound/package.nix
new file mode 100644
index 000000000000..83bd5bba6bf5
--- /dev/null
+++ b/pkgs/by-name/ms/mssqlhound/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "mssqlhound";
+  version = "2.0.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SpecterOps";
+    repo = "MSSQLHound";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iiOCpLmwmINwYl8FAlfedB8oE3vuDDGObR66qNuup/4=";
+  };
+
+  vendorHash = "sha256-Jro1aiZgdoG9ro9R8WRqSCjYb9UmIz6WIZ4/jAl9y+o=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkPhase = ''
+    go test ./...
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Go collector for adding MSSQL attack paths to BloodHound with OpenGraph";
+    homepage = "https://github.com/SpecterOps/MSSQLHound";
+    changelog = "https://github.com/SpecterOps/MSSQLHound/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    mainProgram = "mssqlhound";
+  };
+})
