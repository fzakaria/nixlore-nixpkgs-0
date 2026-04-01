From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.seleniumbase: init at 4.47.9
Date: Wed, 01 Apr 2026 21:20:12 +0000
Message-ID: <505822.patch.e0464c10eb96@nixpkgs.nixlore.dev>
In-Reply-To: <505822@nixpkgs.nixlore.dev>
References: <505822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505822/commits/e0464c10eb9662fdf2d2327afefb7ecfa15603e6
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/seleniumbase/default.nix   | 165 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 167 insertions(+)
 create mode 100644 pkgs/development/python-modules/seleniumbase/default.nix

diff --git a/pkgs/development/python-modules/seleniumbase/default.nix b/pkgs/development/python-modules/seleniumbase/default.nix
new file mode 100644
index 000000000000..7d0a0c0017c6
--- /dev/null
+++ b/pkgs/development/python-modules/seleniumbase/default.nix
@@ -0,0 +1,165 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  # Python dependencies
+  attrs,
+  certifi,
+  exceptiongroup,
+  websockets,
+  filelock,
+  fasteners,
+  mycdp,
+  platformdirs,
+  typing-extensions,
+  sbvirtualdisplay,
+  markupsafe,
+  jinja2,
+  parse,
+  parse-type,
+  colorama,
+  pyyaml,
+  pygments,
+  idna,
+  charset-normalizer,
+  requests,
+  sniffio,
+  h11,
+  outcome,
+  trio,
+  trio-websocket,
+  wsproto,
+  websocket-client,
+  selenium,
+  cssselect,
+  nest-asyncio,
+  sortedcontainers,
+  execnet,
+  iniconfig,
+  soupsieve,
+  beautifulsoup4,
+  pyotp,
+  xlib,
+  pyautogui,
+  markdown-it-py,
+  mdurl,
+  rich,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "seleniumbase";
+  version = "4.47.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "seleniumbase";
+    repo = "SeleniumBase";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GjGSLhNYfwTikUcTxF2P3YmdoHpFuJoVhPGtrht9zG0=";
+  };
+
+  pythonRemoveDeps = [
+    "pip"
+    "mycdp"
+    "pynose"
+    "sbvirtualdisplay"
+    "pdbp"
+    "setuptools"
+    "packaging"
+    "wheel"
+    "tabcompleter"
+    "pluggy"
+    "pytest"
+    "pytest-html"
+    "pytest-metadata"
+    "pytest-ordering"
+    "pytest-rerunfailures"
+    "pytest-xdist"
+    "parameterized"
+    "behave"
+  ];
+
+  pythonRelaxDeps = [
+    "attrs"
+    "certifi"
+    "filelock"
+    "platformdirs"
+    "parse"
+    "pygments"
+    "charset-normalizer"
+    "requests"
+    "trio"
+    "selenium"
+    "cssselect"
+    "nest-asyncio"
+    "pyautogui"
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    attrs
+    certifi
+    exceptiongroup
+    websockets
+    filelock
+    fasteners
+    mycdp
+    platformdirs
+    typing-extensions
+    sbvirtualdisplay
+    markupsafe
+    jinja2
+    parse
+    parse-type
+    colorama
+    pyyaml
+    pygments
+    idna
+    charset-normalizer
+    requests
+    sniffio
+    h11
+    outcome
+    trio
+    trio-websocket
+    wsproto
+    websocket-client
+    selenium
+    cssselect
+    nest-asyncio
+    sortedcontainers
+    execnet
+    iniconfig
+    soupsieve
+    beautifulsoup4
+    pyotp
+    xlib
+    pyautogui
+    markdown-it-py
+    mdurl
+    rich
+  ];
+
+  # Tests all require network access
+  doCheck = false;
+
+  pythonCheckImports = [
+    "seleniumbase"
+    "sbase"
+  ];
+
+  meta = {
+    changelog = "https://github.com/seleniumbase/SeleniumBase/releases/tag/v${finalAttrs.version}";
+    description = "APIs for browser automation, testing, and bypassing bot-detection";
+    homepage = "https://seleniumbase.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pyrox0
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb7a31f4304b..14487b09115a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17423,6 +17423,8 @@ self: super: with self; {
 
   selenium-wire = callPackage ../development/python-modules/selenium-wire { };
 
+  seleniumbase = callPackage ../development/python-modules/seleniumbase { };
+
   semantic-version = callPackage ../development/python-modules/semantic-version { };
 
   semaphore-bot = callPackage ../development/python-modules/semaphore-bot { };
