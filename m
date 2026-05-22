From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayback-machine-archiver: 1.9.1 -> 3.5.0
Date: Fri, 22 May 2026 00:25:34 +0000
Message-ID: <522849.patch.5360fcd3dc29@nixpkgs.nixlore.dev>
In-Reply-To: <522849@nixpkgs.nixlore.dev>
References: <522849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522849/commits/5360fcd3dc292ff81b24b43b086ad7d8d8ba5104
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/wayback-machine-archiver/package.nix    | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/wayback-machine-archiver/package.nix b/pkgs/by-name/wa/wayback-machine-archiver/package.nix
index cee762eee845..4ef723fd027b 100644
--- a/pkgs/by-name/wa/wayback-machine-archiver/package.nix
+++ b/pkgs/by-name/wa/wayback-machine-archiver/package.nix
@@ -6,33 +6,31 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "wayback-machine-archiver";
-  version = "1.9.1";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agude";
     repo = "wayback-machine-archiver";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0dnnqx507gpj8wsx6f2ivfmha969ydayiqsvxh23p9qcixw9257x";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gowktQvJg09iD+6KhP/EpYXOGMXXWy4nAaxvEc2sh3o=";
   };
 
   build-system = with python3.pkgs; [
     setuptools
-    pypandoc
   ];
 
-  dependencies = with python3.pkgs; [ requests ];
+  dependencies = with python3.pkgs; [
+    requests
+    python-dotenv
+    urllib3
+  ];
 
   nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
     requests-mock
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail \"pytest-runner\", ""
-  '';
-
   pythonImportsCheck = [ "wayback_machine_archiver" ];
 
   meta = {
