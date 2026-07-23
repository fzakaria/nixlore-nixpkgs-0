From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ziglint: init at 0.5.3
Date: Thu, 23 Jul 2026 04:14:40 +0000
Message-ID: <544762.patch.5cf22903489f@nixpkgs.nixlore.dev>
In-Reply-To: <544762@nixpkgs.nixlore.dev>
References: <544762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544762/commits/5cf22903489f2cda3e0c6ee452d2fa045fa28ff2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a1273d665a1e94eb0e3fbdc87fd5b2895327375)
---
 pkgs/by-name/zi/ziglint/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/zi/ziglint/package.nix

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
new file mode 100644
index 000000000000..36de1a77f914
--- /dev/null
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig_0_16,
+  versionCheckHook,
+}:
+
+let
+  zig = zig_0_16;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ziglint";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "rockorager";
+    repo = "ziglint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kLcUIFMDJHuCA0rn3l5a3h/E6TUwNWA5mWRADCDB1cw=";
+  };
+
+  postPatch = ''
+    substituteInPlace build.zig \
+      --replace-fail "getVersion(b)" '"${finalAttrs.version}"'
+  '';
+
+  nativeBuildInputs = [ zig.hook ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  doCheck = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/rockorager/ziglint";
+    description = "Linter for Zig source code";
+    changelog = "https://github.com/rockorager/ziglint/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xqtc161 ];
+    mainProgram = "ziglint";
+    inherit (zig.meta) platforms;
+  };
+})
