From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchsmb: init
Date: Sat, 06 Sep 2025 07:56:09 +0000
Message-ID: <440612.patch.3449acf6fad3@nixpkgs.nixlore.dev>
In-Reply-To: <440612@nixpkgs.nixlore.dev>
References: <440612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440612/commits/3449acf6fad3bcc200051fa322c7cbe2fc4dd968
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: 4a-42 <22332960+4a-42@users.noreply.github.com>
Co-authored-by: Aaron Hall <aaronchall@yahoo.com>
---
 pkgs/build-support/fetchsmb/default.nix | 55 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/build-support/fetchsmb/default.nix

diff --git a/pkgs/build-support/fetchsmb/default.nix b/pkgs/build-support/fetchsmb/default.nix
new file mode 100644
index 000000000000..34c6a0f5ee3b
--- /dev/null
+++ b/pkgs/build-support/fetchsmb/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchurl,
+}:
+
+lib.extendMkDerivation (
+  {
+    host,
+    path,
+    workgroup,
+
+    tls ? false,
+    private ? false,
+    varPrefix ? null,
+    ... # For hash agility
+  }@args:
+  let
+    baseUrl = "${if tls then "smbs" else "smb"}://${host}/${path}";
+    passthruAttrs = removeAttrs args [
+      "host"
+      "path"
+      "workgroup"
+      "tls"
+      "private"
+      "varPrefix"
+    ];
+    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_SMB_PRIVATE_";
+    privateAttrs = lib.optionalAttrs private {
+      netrcPhase = ''
+        if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
+          echo "Error: Private fetchsmb requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
+          exit 1
+        fi
+        cat > netrc <<EOF
+        machine ${host}
+          login ''$${varBase}USERNAME
+          password ''$${varBase}PASSWORD
+        EOF
+      '';
+      netrcImpureEnvVars = [
+        "${varBase}USERNAME"
+        "${varBase}PASSWORD"
+      ];
+    };
+
+    fetcherArgs = {
+      url = baseUrl;
+      curlOpts = "-w ${workgroup}";
+    }
+    // passthruAttrs
+    // privateAttrs;
+
+  in
+  fetchurl fetcherArgs
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b206b71e3373..834bc1202db2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -480,6 +480,8 @@ with pkgs;
 
   fetchpijul = callPackage ../build-support/fetchpijul { };
 
+  fetchsmb = callPackage ../build-support/fetchsmb { };
+
   inherit (callPackages ../build-support/node/fetch-yarn-deps { })
     fixup-yarn-lock
     prefetch-yarn-deps
