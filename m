From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.mbdata: init at 30.0.1
Date: Mon, 04 May 2026 18:25:04 +0000
Message-ID: <516595.patch.cc2ed4854517@nixpkgs.nixlore.dev>
In-Reply-To: <516595@nixpkgs.nixlore.dev>
References: <516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516595/commits/cc2ed4854517e0e51fdc9466d88f1c46296431a8
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mbdata/default.nix         | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/mbdata/default.nix

diff --git a/pkgs/development/python-modules/mbdata/default.nix b/pkgs/development/python-modules/mbdata/default.nix
new file mode 100644
index 000000000000..8fb8a861e9aa
--- /dev/null
+++ b/pkgs/development/python-modules/mbdata/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  poetry-dynamic-versioning,
+  lxml,
+  six,
+  sqlalchemy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mbdata";
+  version = "30.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "metabrainz";
+    repo = "mbdata";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FHA3bdEWuPBkvS+cyqVWpPfPaOlG0mCuchDcA0TWMuo=";
+  };
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    lxml
+    six
+    sqlalchemy
+  ];
+
+  pythonImportsCheck = [ "mbdata" ];
+
+  meta = {
+    description = "MusicBrainz database tools";
+    downloadPage = "https://github.com/metabrainz/mbdata/releases";
+    homepage = "https://github.com/metabrainz/mbdata";
+    changelog = "https://github.com/metabrainz/mbdata/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
