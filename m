From: "Joshua Morris" <7028289+joshua-morris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkfinder: init at 0-unstable-2024-04-13
Date: Fri, 08 May 2026 06:15:12 +0000
Message-ID: <517942.patch.fcd938f6250d@nixpkgs.nixlore.dev>
In-Reply-To: <517942@nixpkgs.nixlore.dev>
References: <517942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517942/commits/fcd938f6250d278c6e344fefd1538f52e6068f8a
X-GitHub-Login: joshua-morris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkfinder/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/li/linkfinder/package.nix

diff --git a/pkgs/by-name/li/linkfinder/package.nix b/pkgs/by-name/li/linkfinder/package.nix
new file mode 100644
index 000000000000..2b87e726d183
--- /dev/null
+++ b/pkgs/by-name/li/linkfinder/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3,
+  python3Packages,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "linkfinder";
+  version = "0-unstable-2024-04-13";
+  pyproject = false;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "GerbenJavado";
+    repo = "LinkFinder";
+    rev = "1debac5dace4724fd6187c06f133578dae51c86f";
+    hash = "sha256-B1mP2twGjuQC09GZodBl/8R2JhUKkU0q3ZQkPSXZbNI=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  propagatedBuildInputs = with python3Packages; [ jsbeautifier ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 linkfinder.py $out/share/linkfinder/linkfinder.py
+    install -Dm644 template.html $out/share/linkfinder/template.html
+    makeWrapper ${lib.getExe python3} $out/bin/linkfinder \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --add-flags "$out/share/linkfinder/linkfinder.py"
+    runHook postInstall
+  '';
+
+  doCheck = false; # no test suite
+
+  meta = {
+    description = "Discover endpoints and parameters in JavaScript files";
+    homepage = "https://github.com/GerbenJavado/LinkFinder";
+    license = lib.licenses.mit;
+    mainProgram = "linkfinder";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
