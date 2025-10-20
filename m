From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchgha: init at 2.4.2
Date: Mon, 20 Oct 2025 11:58:06 +0000
Message-ID: <453839.patch.2c85c1fc5d33@nixpkgs.nixlore.dev>
In-Reply-To: <453839@nixpkgs.nixlore.dev>
References: <453839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453839/commits/2c85c1fc5d335c34a42a2e30daf611190010729c
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchgha/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/wa/watchgha/package.nix

diff --git a/pkgs/by-name/wa/watchgha/package.nix b/pkgs/by-name/wa/watchgha/package.nix
new file mode 100644
index 000000000000..64d4626749a2
--- /dev/null
+++ b/pkgs/by-name/wa/watchgha/package.nix
@@ -0,0 +1,42 @@
+{ lib,
+  python3Packages,
+  fetchPypi
+}:
+with python3Packages;
+buildPythonApplication rec {
+  pname = "watchgha";
+  version = "2.4.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname;
+    inherit version;
+    hash = "sha256-RtmCC+twOk+viWY7WTbTzuxHTM3MOww+sRuEvlemCcI=";
+  };
+
+  buildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    dulwich
+    exceptiongroup
+    httpx
+    rich
+    trio
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Live display of current GitHub action runs";
+    mainProgram = "watch_gha_runs";
+    homepage = "https://github.com/nedbat/watchgha";
+    license = licenses.apsl20;
+    maintainers = with maintainers; [ purcell ];
+    platforms = platforms.all;
+  };
+}
