From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] introspectre: init at 1.13.5
Date: Mon, 24 Aug 2026 09:34:23 +0000
Message-ID: <556004.patch.90c0f0d18837@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/90c0f0d188375866e2b94fee4e05d87308b83ba1
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to scan graphql endpoint and find some vulnerabilities

https://github.com/m3m0rydmp/Introspectre
---
 pkgs/by-name/in/introspectre/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/in/introspectre/package.nix

diff --git a/pkgs/by-name/in/introspectre/package.nix b/pkgs/by-name/in/introspectre/package.nix
new file mode 100644
index 000000000000..0dd37646533c
--- /dev/null
+++ b/pkgs/by-name/in/introspectre/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  sqlite,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "introspectre";
+  version = "1.13.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "m3m0rydmp";
+    repo = "Introspectre";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3wiVw51vHK1hrk6UUFIrUP7l3UkvFe1XSxVEvKZT9Ro=";
+  };
+
+  cargoHash = "sha256-FzNm9/iC7DTmMvGiV/SEWc2VXc0X3y9SYRhNWRd+NNU=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+  };
+
+  checkFlags = [
+    "--skip=traffic::tests::session_headers_match_target_host_and_pick_auth_cookies"
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to scan graphql endpoint and find some vulnerabilities";
+    homepage = "https://github.com/m3m0rydmp/Introspectre";
+    changelog = "https://github.com/m3m0rydmp/Introspectre/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "introspectre";
+  };
+})
