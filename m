From: "Simon" <175155691+Simon-Weij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endcord: init at 1.4.2
Date: Tue, 19 May 2026 16:42:56 +0000
Message-ID: <521999.patch.8d89ab2e4df5@nixpkgs.nixlore.dev>
In-Reply-To: <521999@nixpkgs.nixlore.dev>
References: <521999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521999/commits/8d89ab2e4df51f5a678accd06170b6e9e55b426d
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endcord/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/en/endcord/package.nix

diff --git a/pkgs/by-name/en/endcord/package.nix b/pkgs/by-name/en/endcord/package.nix
new file mode 100644
index 000000000000..9f927b77170d
--- /dev/null
+++ b/pkgs/by-name/en/endcord/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python313Packages,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+python313Packages.buildPythonApplication (finalAttrs: {
+  pname = "endcord";
+  version = "1.4.2";
+  src = fetchFromGitHub {
+    owner = "sparklost";
+    repo = "endcord";
+    tag = "${finalAttrs.version}";
+    sha256 = "sha256-YY9NRK5ZXH5Ry7FCGQ158AySRcPwr+jNh2QrcP1YlV4=";
+  };
+  propagatedBuildInputs = with python313Packages; [
+    filetype
+    numpy
+    orjson
+    protobuf
+    pycryptodome
+    pysocks
+    python-socks
+    qrcode
+    soundcard
+    soundfile
+    urllib3
+    websocket-client
+    emoji
+    pynacl
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  pythonRelaxDeps = true;
+  pyproject = true;
+  build-system = with python313Packages; [
+    setuptools
+    wheel
+    cython
+  ];
+  postInstall = ''
+    install -Dm644 $src/main.py "$out/${python313Packages.python.sitePackages}/main.py"
+    cp -r $src/endcord "$out/${python313Packages.python.sitePackages}/endcord"
+    makeWrapper ${python313Packages.python.interpreter} $out/bin/endcord \
+      --add-flags "$out/${python313Packages.python.sitePackages}/main.py" \
+      --prefix PYTHONPATH : "$out/${python313Packages.python.sitePackages}:${python313Packages.makePythonPath finalAttrs.propagatedBuildInputs}"
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Feature rich Discord TUI client.";
+    homepage = "https://github.com/sparklost/endcord";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Simon-Weij ];
+    platforms = lib.platforms.linux;
+    mainProgram = "endcord";
+  };
+})
