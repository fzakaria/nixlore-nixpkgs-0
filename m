From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.datasethoster: init at 0.1-unstable-2024-05-01
Date: Mon, 04 May 2026 18:25:01 +0000
Message-ID: <516595.patch.5feb2d6b608e@nixpkgs.nixlore.dev>
In-Reply-To: <516595@nixpkgs.nixlore.dev>
References: <516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516595/commits/5feb2d6b608e179abccd21798e1457896d6a7f7d
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datasethoster/default.nix  | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/datasethoster/default.nix

diff --git a/pkgs/development/python-modules/datasethoster/default.nix b/pkgs/development/python-modules/datasethoster/default.nix
new file mode 100644
index 000000000000..babe9dd9bbe2
--- /dev/null
+++ b/pkgs/development/python-modules/datasethoster/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  flask,
+  pydantic_1,
+  sentry-sdk,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "datasethoster";
+  version = "0.1-unstable-2024-05-01";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "metabrainz";
+    repo = "data-set-hoster";
+    rev = "830ecb2b2120acbd5deed2dab4587784c7be04b6";
+    hash = "sha256-zZgSEVX686Wne3tp/Qtrr4PjlC4GwvFrjsBPD5AYYtM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    flask
+    pydantic_1
+    sentry-sdk
+    six
+  ];
+
+  pythonImportsCheck = [ "datasethoster" ];
+
+  meta = {
+    description = "Super simple data set hoster";
+    homepage = "https://github.com/metabrainz/data-set-hoster";
+    changelog = "https://github.com/metabrainz/data-set-hoster/commit/${finalAttrs.src.rev}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
