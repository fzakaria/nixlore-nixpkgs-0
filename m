From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxModules.coraza: init at 0.21.0
Date: Sat, 26 Sep 2026 01:09:38 +0000
Message-ID: <567023.patch.82e2b17d9bb5@nixpkgs.nixlore.dev>
In-Reply-To: <567023@nixpkgs.nixlore.dev>
References: <567023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567023/commits/82e2b17d9bb55cee9ec1e58e39bd842f28fb315a
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nginx-coraza.nix                  | 49 +++++++++++++++++++
 .../http/nginx/modules/coraza/package.nix     | 46 +++++++++++++++++
 3 files changed, 96 insertions(+)
 create mode 100644 nixos/tests/nginx-coraza.nix
 create mode 100644 pkgs/servers/http/nginx/modules/coraza/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a02c12f93e92..1d347ba5a421 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1260,6 +1260,7 @@ in
   nginx = runTest ./nginx.nix;
   nginx-auth = runTest ./nginx-auth.nix;
   nginx-compression = runTest ./nginx-compression.nix;
+  nginx-coraza = runTest ./nginx-coraza.nix;
   nginx-dynamic-modules = runTest ./nginx-dynamic-modules.nix;
   nginx-etag = runTest ./nginx-etag.nix;
   nginx-etag-compression = runTest ./nginx-etag-compression.nix;
diff --git a/nixos/tests/nginx-coraza.nix b/nixos/tests/nginx-coraza.nix
new file mode 100644
index 000000000000..b3ab84ce7523
--- /dev/null
+++ b/nixos/tests/nginx-coraza.nix
@@ -0,0 +1,49 @@
+{ ... }:
+{
+  name = "nginx-coraza";
+
+  nodes.machine =
+    {
+      config,
+      lib,
+      pkgs,
+      ...
+    }:
+    {
+      services.nginx = {
+        enable = true;
+        additionalModules = [ pkgs.nginxModules.coraza ];
+        virtualHosts.localhost =
+          let
+            coraza_conf = pkgs.writeText "coraza.conf" ''
+              SecRuleEngine On
+              SecDefaultAction "phase:1,log,auditlog,deny,status:403"
+              SecDefaultAction "phase:2,log,auditlog,deny,status:403"
+              SecRule REQUEST_METHOD   "HEAD"        "id:100, phase:1, block"
+              SecRule REQUEST_FILENAME "secret.html" "id:101, phase:2, block"
+            '';
+            testroot = pkgs.runCommand "testroot" { } ''
+              mkdir -p $out
+              echo "<html><body>Hello World!</body></html>" > $out/index.html
+              echo "s3cret" > $out/secret.html
+            '';
+          in
+          {
+            root = testroot;
+            extraConfig = ''
+              coraza on;
+              coraza_rules_file ${coraza_conf};
+            '';
+          };
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit("nginx")
+
+    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/")
+    assert "Hello World!" in response
+
+    machine.fail("curl -fvvv -X HEAD -s http://127.0.0.1/")
+    machine.fail("curl -fvvv -s http://127.0.0.1/secret.html")
+  '';
+}
diff --git a/pkgs/servers/http/nginx/modules/coraza/package.nix b/pkgs/servers/http/nginx/modules/coraza/package.nix
new file mode 100644
index 000000000000..67751310f7a6
--- /dev/null
+++ b/pkgs/servers/http/nginx/modules/coraza/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromGitHub,
+  makeSetupHook,
+  mkNginxPlugin,
+  nixosTests,
+  pkgs,
+  lib,
+
+  libcoraza,
+}:
+
+let
+  # coraza nginx connector deliberately uses dynamic linking. static linking
+  # does not work; it results in a silent drop of all requests. so embed
+  # libcoraza location in RPATH.
+  corazaNginxRpathHook = makeSetupHook { name = "coraza-nginx-rpath-hook"; } (
+    pkgs.writeText "coraza-nginx-rpath-hook.sh" ''
+      appendToVar postFixup 'patchelf --add-rpath ${lib.makeLibraryPath [ libcoraza ]} "$out/bin/nginx"'
+    ''
+  );
+in
+mkNginxPlugin (finalAttrs: {
+  pname = "coraza";
+  version = "0.21.0";
+  src = fetchFromGitHub {
+    owner = "corazawaf";
+    repo = "coraza-nginx";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-QnaN7HaSuqrw2XIB/oSIzR9kpIzid1HDjgJvWd5Dd40=";
+  };
+
+  buildInputs = [
+    libcoraza
+    corazaNginxRpathHook
+  ];
+
+  passthru.tests = {
+    basic = nixosTests.nginx-coraza;
+  };
+
+  meta = {
+    description = "NGINX plugin for the Coraza web application firewall";
+    homepage = "https://github.com/corazawaf/coraza-nginx";
+    license = [ lib.licenses.asl20 ];
+  };
+})
