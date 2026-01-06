From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdroidserver: 2.4.3 -> 2.4.3-unstable-2026-01-05
Date: Tue, 06 Jan 2026 18:33:08 +0000
Message-ID: <477514.patch.d7dd6f410829@nixpkgs.nixlore.dev>
In-Reply-To: <477514@nixpkgs.nixlore.dev>
References: <477514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477514/commits/d7dd6f4108291f0187f7527921d092bbf8d56b5c
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix | 89 ++++++++++++------------
 1 file changed, 43 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index 068f4699e8c0..cbdf50552814 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -4,7 +4,9 @@
   python3Packages,
   fetchPypi,
   apksigner,
+  gradlew-fdroid,
   installShellFiles,
+  withLibvirt ? true,
 }:
 
 let
@@ -16,23 +18,17 @@ let
 in
 pythonPackages.buildPythonApplication rec {
   pname = "fdroidserver";
-  version = "2.4.3";
+  version = "2.4.3-unstable-2026-01-05";
 
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
-    tag = version;
-    hash = "sha256-9gRMjqxYKB/OSu1vn3jtNy1hROCpm8yJptlhkTt2hZw=";
+    rev = "0382fd5a896b3629868f0f78f9bbc6297c48d469";
+    hash = "sha256-U9NGUfEDRneV4SFMTQMo3JZen8imG/LpphduZt1udBo=";
   };
 
-  pythonRelaxDeps = [
-    "androguard"
-    "pyasn1"
-    "pyasn1-modules"
-  ];
-
   pythonRemoveDeps = [
     "puremagic" # Only used as a fallback when magic is not installed
   ];
@@ -47,8 +43,6 @@ pythonPackages.buildPythonApplication rec {
   '';
 
   postInstall = ''
-    patchShebangs gradlew-fdroid
-    install -m 0755 gradlew-fdroid $out/bin
     installShellCompletion --cmd fdroid \
       --bash completion/bash-completion
   '';
@@ -60,48 +54,51 @@ pythonPackages.buildPythonApplication rec {
     babel
   ];
 
-  dependencies = with pythonPackages; [
-    androguard
-    biplist
-    clint
-    defusedxml
-    gitpython
-    libcloud
-    libvirt
-    magic
-    mwclient
-    oscrypto
-    paramiko
-    pillow
-    platformdirs
-    pyasn1
-    pyasn1-modules
-    pycountry
-    python-vagrant
-    pyyaml
-    qrcode
-    requests
-    (ruamel-yaml.overrideAttrs (old: {
-      src = fetchPypi {
-        pname = "ruamel.yaml";
-        version = "0.17.21";
-        hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
-      };
-    }))
-    sdkmanager
-    yamllint
-  ];
+  dependencies =
+    with pythonPackages;
+    [
+      androguard
+      clint
+      defusedxml
+      gitpython
+      magic
+      oscrypto
+      paramiko
+      pillow
+      platformdirs
+      asn1crypto
+      pyyaml
+      python-vagrant
+      qrcode
+      requests
+      (ruamel-yaml.overrideAttrs (old: {
+        src = fetchPypi {
+          pname = "ruamel.yaml";
+          version = "0.17.21";
+          hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
+        };
+      }))
+      sdkmanager
+      yamllint
+    ]
+    ++ lib.optionals withLibvirt [
+      libvirt
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      biplist
+      pycountry
+    ];
 
   makeWrapperArgs = [
     "--prefix"
     "PATH"
     ":"
-    "${lib.makeBinPath [ apksigner ]}"
+    "${lib.makeBinPath [
+      apksigner
+      gradlew-fdroid
+    ]}"
   ];
 
-  # no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "fdroidserver" ];
 
   meta = {
