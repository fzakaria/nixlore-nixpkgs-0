From: "Pivok" <pivoc@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bandcamp-dl: init at 0.0.17
Date: Sun, 30 Nov 2025 11:50:45 +0000
Message-ID: <466547.patch.69a3a34adef8@nixpkgs.nixlore.dev>
In-Reply-To: <466547@nixpkgs.nixlore.dev>
References: <466547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466547/commits/69a3a34adef8ad7275ffeff964975f6f28208b9c
X-GitHub-Login: Pivok7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bandcamp-dl/package.nix | 66 +++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ba/bandcamp-dl/package.nix

diff --git a/pkgs/by-name/ba/bandcamp-dl/package.nix b/pkgs/by-name/ba/bandcamp-dl/package.nix
new file mode 100644
index 000000000000..d7e8df97c0e9
--- /dev/null
+++ b/pkgs/by-name/ba/bandcamp-dl/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+let
+  # Upstream is unmaintained so we fetch it directly from github
+  # instead of moving it to a seperate package
+  unicode-slugify =
+    let
+      pname = "unicode-slugify";
+      version = "0.1.5";
+    in
+    python3Packages.buildPythonPackage {
+      format = "setuptools";
+      inherit pname version;
+
+      src = fetchFromGitHub {
+        owner = "mozilla";
+        repo = "unicode-slugify";
+        rev = "74d175dd4c9d21b1586842a3909118c7ec58f4ce";
+        hash = "sha256-m67ZvXr/iDOWL8UcRbKGWIw+zvV1WCUjMc3Y2hvzY0E=";
+      };
+
+      propagatedBuildInputs = with python3Packages; [
+        six
+        unidecode
+      ];
+
+      doCheck = false;
+    };
+in
+python3Packages.buildPythonPackage rec {
+  pname = "bandcamp-dl";
+  version = "0.0.17";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Evolution0";
+    repo = "bandcamp-dl";
+    tag = "v${version}";
+    hash = "sha256-PNyVEzwRMXE0AtTTg+JyWw6+FSuxobi3orXuxkG0kxw=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    beautifulsoup4
+    demjson3
+    mutagen
+    requests
+    unicode-slugify
+  ];
+
+  meta = {
+    description = "Simple python script to download Bandcamp albums";
+    homepage = "https://github.com/Evolution0/bandcamp-dl";
+    maintainers = [ lib.maintainers.pivok ];
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.all;
+  };
+}
