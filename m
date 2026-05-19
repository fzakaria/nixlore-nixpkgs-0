From: "xeni" <xeni@koeln.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidekeeper-cli: init at v26.6.17.4
Date: Tue, 19 May 2026 22:55:32 +0000
Message-ID: <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
In-Reply-To: <522094@nixpkgs.nixlore.dev>
References: <522094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522094/commits/13ab06516b4f9630289e0d7af349068f5e1fa193
X-GitHub-Login: Gernomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidekeeper-cli/package.nix | 33 ++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ti/tidekeeper-cli/package.nix

diff --git a/pkgs/by-name/ti/tidekeeper-cli/package.nix b/pkgs/by-name/ti/tidekeeper-cli/package.nix
new file mode 100644
index 000000000000..88499e6e6e37
--- /dev/null
+++ b/pkgs/by-name/ti/tidekeeper-cli/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tidekeeper-cli";
+  version = "v2026.5.17.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "OpenNerdz";
+    repo = "tidekeeper-cli";
+    rev = "v2026.5.16.7";
+    hash = "sha256-OXKnsIkQwJKSPSldUpR1q+iXbDVp8u5eb6I4BruSxPg=";
+  };
+  sourceRoot = "./source/TIDALDL-PY/";
+  propagatedBuildInputs = with python3Packages; [ aigpy ];
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/OpenNerdz/tidekeeper-cli";
+    description = "Fork of Tidal-DL; an application that lets you download videos and tracks from Tidal.";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.xeni ];
+    platforms = lib.platforms.all;
+    mainProgram = "tidekeeper-cli";
+  };
+})
