From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bbot: init at 2.7.2
Date: Fri, 26 Dec 2025 21:10:54 +0000
Message-ID: <474437.patch.7ffcd121282a@nixpkgs.nixlore.dev>
In-Reply-To: <474437@nixpkgs.nixlore.dev>
References: <474437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474437/commits/7ffcd121282af845b36d2d9b77c941b6acaf4a67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OSINT automation for hackers

https://pypi.org/project/bbot/
---
 pkgs/by-name/bb/bbot/package.nix | 75 ++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/bb/bbot/package.nix

diff --git a/pkgs/by-name/bb/bbot/package.nix b/pkgs/by-name/bb/bbot/package.nix
new file mode 100644
index 000000000000..967bd75d2a17
--- /dev/null
+++ b/pkgs/by-name/bb/bbot/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "bbot";
+  version = "2.7.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vpKezG1nJVxQE4Qijf8feeRFD4hjy98HznVDXL+MBkE=";
+  };
+
+  pythonRelaxDeps = [
+    "dnspython"
+    "radixtarget"
+    "regex"
+    "tabulate"
+  ];
+
+  build-system = with python3.pkgs; [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = with python3.pkgs; [
+    ansible-core
+    ansible-runner
+    beautifulsoup4
+    cachetools
+    cloudcheck
+    deepdiff
+    dnspython
+    httpx
+    idna
+    jinja2
+    lxml
+    mmh3
+    omegaconf
+    orjson
+    psutil
+    puremagic
+    pycryptodome
+    pydantic
+    pyjwt
+    pyzmq
+    radixtarget
+    regex
+    setproctitle
+    socksio
+    tabulate
+    tldextract
+    unidecode
+    websockets
+    wordninja
+    xmltojson
+    xxhash
+    yara-python
+
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  meta = {
+    description = "OSINT automation for hackers";
+    homepage = "https://pypi.org/project/bbot/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "bbot";
+  };
+}
