From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: skip tests on incompatible kernel versions
Date: Fri, 12 Sep 2025 21:56:03 +0000
Message-ID: <442489.patch.408f5f946123@nixpkgs.nixlore.dev>
In-Reply-To: <442489@nixpkgs.nixlore.dev>
References: <442489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442489/commits/408f5f946123b865c50a3321d37b312cf0d1e8c4
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index c3891e1badff..e1939de18cda 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -175,6 +175,46 @@ buildGoModule (finalAttrs: {
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
+  # copied from pkgs/build-support/go/module.nix, with modification
+  checkPhase = ''
+    runHook preCheck
+    # We do not set trimpath for tests, in case they reference test assets
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+
+    local -x skipTests=0
+    local kernelVersion=$(uname -r)
+    local -a brokenVersions=(${
+      toString [
+        "6.6.102"
+        "6.6.103"
+        "6.6.103"
+        "6.12.42"
+        "6.12.43"
+        "6.12.44"
+        "6.12.45"
+        "6.16.5"
+      ]
+    })
+    for v in ''${brokenVersions[@]}; do
+      if [[ $kernelVersion == $v ]]; then
+        skipTests=1
+      fi
+    done
+
+    if (( $skipTests == 0 )); then
+      for pkg in $(getGoDirs test); do
+        buildGoDir test "$pkg"
+      done
+    else
+      cat <<eof
+        Skipping tests as we are on an incompatible kernel version ($kernelVersion).
+        Refer to https://github.com/tailscale/tailscale/issues/16966 and https://github.com/NixOS/nixpkgs/issues/438765.
+    eof
+    fi
+
+    runHook postCheck
+  '';
+
   postInstall = ''
     ln -s $out/bin/tailscaled $out/bin/tailscale
     moveToOutput "bin/derper" "$derper"
