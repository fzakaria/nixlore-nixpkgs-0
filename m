From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Wed, 10 Jun 2026 16:58:07 +0000
Message-ID: <517497.c4672457447@nixpkgs.nixlore.dev>
In-Reply-To: <517497@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#issuecomment-4672457447
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased for some updates; here's the readable version of the diff

`git range-diff 350ab3e...5ad17ac`

async-substrate-interface
```diff
-    version = "2.0.2";
+    version = "2.1.0";

-    hash = "sha256-Fd56RgDmi8D4eAx/N6BRB9dEhfYJe8vTsboodPVTXX8=";
+    hash = "sha256-XvJmE0ZUVaX55m3yl49nTNITNAWQAveeIeOhD20pHQo=";

+  # Can be removed once a76a96a hits master.
+  pythonRelaxDeps = [ "wheel" ];

-    changelog = "https://github.com/latent-to/async-substrate-interface/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/latent-to/async-substrate-interface/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
bittensor-cli
```diff
-  version = "9.21.0";
+  version = "9.22.1";

-    hash = "sha256-S4omNwksE2tvGjdXBBOdFRvy1KcHrWt87o2kWIC8Sz0=";
+    hash = "sha256-0WWlSNbSd+5dWb15H4cZb590b4J7XQBNmPHkTrcZZJo=";

+  pythonRelaxDeps = [
+    "rich"
+    "typer"
+    # Can be removed once a76a96a hits master.
+    "wheel"
+  ];
```
msgpack-numpy-opentensor
```diff
-  format = "setuptools";
+  pyproject = true;

-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     msgpack
     numpy
   ];

+  # The GitHub repo does not tag the same releases as PyPi, so we use PyPi directly instead.
    src = fetchFromPypi {

+  changelog = "https://pypi.org/project/msgpack-numpy-opentensor/${finalAttrs.version}";
```
bittensor
```diff
-    version = "10.3.0";
+    version = "10.4.0";

-    hash = "sha256-+YQdJQoYo//59nR//2Qwp5PMts2CHHv/QWW+lk0I3VE=";
+    hash = "sha256-0jCGrnUPTxlAhEUJzErmQgzg/D7/rj/PWp6xnPfgwrg=";

-    "setuptools"
+    # Can be removed once a76a96a hits master
+    "wheel"

-  # bittensor/core/settings.py calls Path.home().mkdir() at import time
-  postFixup = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [
+    # bittensor/core/settings.py calls Path.home().mkdir() at import time.
+    # This is also hit by pythonImportsCheck when doCheck = false, so this does not go in nativeCheckInputs
+    writableTmpDirAsHomeHook
+  ];

-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
```
