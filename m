From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-auth: init at 0.1.0
Date: Tue, 07 Jul 2026 14:54:51 +0000
Message-ID: <539296.patch.4cbafcce37c3@nixpkgs.nixlore.dev>
In-Reply-To: <539296@nixpkgs.nixlore.dev>
References: <539296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539296/commits/4cbafcce37c306af74fe50c05603b688d78231e9
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/numtide/nix-auth

Assisted-by: nix-init
---
 pkgs/by-name/ni/nix-auth/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-auth/package.nix

diff --git a/pkgs/by-name/ni/nix-auth/package.nix b/pkgs/by-name/ni/nix-auth/package.nix
new file mode 100644
index 000000000000..74e0b398a057
--- /dev/null
+++ b/pkgs/by-name/ni/nix-auth/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nix-auth";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "numtide";
+    repo = "nix-auth";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-epsg+elWnZoPjFV/hc113j+JGuxL/ggcEmJJv+Niajo=";
+  };
+
+  vendorHash = "sha256-5X+GG5h9rZTLhDvL6m9LrU5WGT5Ev+aXZ+5ffksBIM8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/numtide/nix-auth/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nix access-token management tool";
+    homepage = "https://github.com/numtide/nix-auth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "nix-auth";
+  };
+})
