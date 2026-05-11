From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] priviblur: init at 0-unstable-2025-08-27
Date: Mon, 11 May 2026 23:10:56 +0000
Message-ID: <519189.patch.e4b14373c5b7@nixpkgs.nixlore.dev>
In-Reply-To: <519189@nixpkgs.nixlore.dev>
References: <519189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519189/commits/e4b14373c5b7f9e8c0e3fd66e7d31887b08013b9
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile gettext catalogs during installation and set the packaged working directory so gettext and the relative templates path work when the wrapper is invoked from any directory. Upstream ships .po files but no generated .mo catalogs.

Patch the dataclass annotation lookup for Python 3.14, where instance lookup no longer exposes class __annotations__; otherwise the settings route returns HTTP 500.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/pr/priviblur/package.nix | 94 +++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/pr/priviblur/package.nix

diff --git a/pkgs/by-name/pr/priviblur/package.nix b/pkgs/by-name/pr/priviblur/package.nix
new file mode 100644
index 000000000000..f7c76f906381
--- /dev/null
+++ b/pkgs/by-name/pr/priviblur/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  makeWrapper,
+  gettext,
+  npf-renderer,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "priviblur";
+  version = "0-unstable-2025-08-27";
+
+  src = fetchFromGitHub {
+    owner = "syeopite";
+    repo = "priviblur";
+    rev = "251a8e67c64d792b3c8c141860ccaa227ce62e4d";
+    hash = "sha256-bN5jY2pEe+C5sZKz4reH0FWB21mZDMvte0GKOc7v/2c=";
+  };
+
+  # Doesn't follow any of the obvious python packaging methods
+  format = "other";
+
+  __structuredAttrs = true;
+
+  propagatedBuildInputs = with python3Packages; [
+    aiofiles
+    aiohttp
+    aiosignal
+    attrs
+    babel
+    dominate
+    frozenlist
+    html5tagger
+    httptools
+    idna
+    intervaltree
+    jinja2
+    markupsafe
+    multidict
+    orjson
+    pyyaml
+    redis
+    sanic
+    sanic-ext
+    pydantic
+    sanic-routing
+    sortedcontainers
+    tracerite
+    typing-extensions
+    ujson
+    uvloop
+    websockets
+    yarl
+    npf-renderer
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    makeWrapper
+  ];
+
+  # Python 3.14 no longer resolves a class's __annotations__ via an instance.
+  postPatch = ''
+    substituteInPlace src/preferences.py \
+      --replace-fail 'self.__annotations__.items()' 'type(self).__annotations__.items()'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/priviblur $out/bin
+    cp -r src locales assets $out/share/priviblur/
+    find $out/share/priviblur/locales -name '*.po' -exec sh -c 'for po do msgfmt --check -o "''${po%.po}.mo" "$po"; done' sh {} +
+    touch $out/share/priviblur/src/__init__.py
+
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/priviblur \
+      --set PYTHONPATH "$PYTHONPATH:$out/share/priviblur" \
+      --chdir "$out/share/priviblur" \
+      --add-flags "-m" \
+      --add-flags "src.server"
+
+  '';
+
+  meta = {
+    description = "Privacy-focused alternative frontend to Tumblr";
+    longDescription = ''
+      Alternative web frontend for Tumblr that focuses on privacy and modern design,
+      providing a lightweight and tracker-free experience.
+    '';
+    homepage = "https://github.com/syeopite/priviblur";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "priviblur";
+  };
+})
