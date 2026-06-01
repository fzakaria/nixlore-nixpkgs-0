From: "ricmaps" <ricardomapurungajunior@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parados: init at 2.26
Date: Mon, 01 Jun 2026 02:44:00 +0000
Message-ID: <526588.patch.479f33b26934@nixpkgs.nixlore.dev>
In-Reply-To: <526588@nixpkgs.nixlore.dev>
References: <526588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526588/commits/479f33b269340128325ab1c5d1438df52e4cdd62
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parados/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pa/parados/package.nix

diff --git a/pkgs/by-name/pa/parados/package.nix b/pkgs/by-name/pa/parados/package.nix
new file mode 100644
index 000000000000..668c746ddd3d
--- /dev/null
+++ b/pkgs/by-name/pa/parados/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+stdenv.mkDerivation {
+  pname = "parados";
+  version = "2.26";
+  src = fetchFromGitHub {
+    owner = "uint23";
+    repo = "parados";
+    tag = "r1.0";
+    hash = "sha256-NcMIW0XLk9f/jz8PUKExls7kOiW0hdnivkGNBwRQyxo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = {
+    description = "Simple home media server for UNIX systems";
+    homepage = "https://github.com/uint23/parados";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ ricardomaps ];
+    mainProgram = "parados";
+    platforms = lib.platforms.unix;
+  };
+}
