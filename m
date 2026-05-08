From: "Joshua Morris" <7028289+joshua-morris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secretfinder: init 0-unstable-2024-05-26
Date: Fri, 08 May 2026 06:57:33 +0000
Message-ID: <517955.patch.c3a796ab3cd6@nixpkgs.nixlore.dev>
In-Reply-To: <517955@nixpkgs.nixlore.dev>
References: <517955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517955/commits/c3a796ab3cd679bfcc79bf593bda610a288f8d52
X-GitHub-Login: joshua-morris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secretfinder/package.nix | 45 ++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/se/secretfinder/package.nix

diff --git a/pkgs/by-name/se/secretfinder/package.nix b/pkgs/by-name/se/secretfinder/package.nix
new file mode 100644
index 000000000000..513b0162f890
--- /dev/null
+++ b/pkgs/by-name/se/secretfinder/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "secretfinder";
+  version = "0-unstable-2024-05-26";
+  pyproject = false;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "m4ll0k";
+    repo = "SecretFinder";
+    rev = "d06119dedd9c1505137d1ec4792d5d5b65c7425d";
+    hash = "sha256-PXmW8t7g6JC12R/xDTi6MN5R2XM3b2zzHH6GVeZfBxk=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    jsbeautifier
+    lxml
+    requests-file
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 SecretFinder.py $out/bin/secretfinder
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Discover sensitive data in JavaScript files";
+    homepage = "https://github.com/m4ll0k/SecretFinder";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "secretfinder";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
