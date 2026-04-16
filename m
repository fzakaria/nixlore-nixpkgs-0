From: "eduardofuncao" <me@eduardofuncao.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squix: init at 0.4.0-beta
Date: Thu, 16 Apr 2026 21:09:42 +0000
Message-ID: <510711.patch.49f5f323e942@nixpkgs.nixlore.dev>
In-Reply-To: <510711@nixpkgs.nixlore.dev>
References: <510711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510711/commits/49f5f323e942576e5dd20ed3b283f7c31fd045fc
X-GitHub-Login: eduardofuncao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squix/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/sq/squix/package.nix

diff --git a/pkgs/by-name/sq/squix/package.nix b/pkgs/by-name/sq/squix/package.nix
new file mode 100644
index 000000000000..89ab281abe86
--- /dev/null
+++ b/pkgs/by-name/sq/squix/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "squix";
+  version = "0.4.0-beta";
+
+  src = fetchFromGitHub {
+    owner = "eduardofuncao";
+    repo = "squix";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-lJOXzBgVgRdUi+btu/eOlYXDLhS2FLEnJQ/UjGk5jF4=";
+  };
+
+  vendorHash = "sha256-JRmNajvCb57dMo8eggOD1m4N01p2RSK8r49pmBB56Z0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  meta = {
+    description = "SQL command-line client with query management and interactive results";
+    homepage = "https://github.com/eduardofuncao/squix";
+    license = lib.licenses.mit;
+    mainProgram = "squix";
+    maintainers = with lib.maintainers; [ eduardofuncao ];
+  };
+})
