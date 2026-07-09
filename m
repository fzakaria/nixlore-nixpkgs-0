From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bentopdf: 1.11.2 -> 2.8.6
Date: Thu, 09 Jul 2026 23:59:28 +0000
Message-ID: <540147.patch.ce922106ccb7@nixpkgs.nixlore.dev>
In-Reply-To: <540147@nixpkgs.nixlore.dev>
References: <540147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540147/commits/ce922106ccb7d3b627d1c80426113221a62b5768
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #518346
---
 nixos/tests/bentopdf/caddy.nix       |  2 +-
 nixos/tests/bentopdf/nginx.nix       |  2 +-
 pkgs/by-name/be/bentopdf/package.nix | 10 ++++------
 3 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/bentopdf/caddy.nix b/nixos/tests/bentopdf/caddy.nix
index 0f4fc88063db..9780f1e890a5 100644
--- a/nixos/tests/bentopdf/caddy.nix
+++ b/nixos/tests/bentopdf/caddy.nix
@@ -22,7 +22,7 @@ import ../make-test-python.nix (
       machine.wait_for_unit("caddy.service")
       machine.wait_for_open_port(80)
       machine.succeed("curl -vvv --fail --show-error --silent --location --insecure http://localhost/")
-      assert "<title>BentoPDF - The Privacy First PDF Toolkit</title>" in machine.succeed("curl --fail --show-error --silent --location --insecure http://localhost/")
+      assert "<title>PDF Tools</title>" in machine.succeed("curl --fail --show-error --silent --location --insecure http://localhost/")
     '';
   }
 )
diff --git a/nixos/tests/bentopdf/nginx.nix b/nixos/tests/bentopdf/nginx.nix
index 257dc909894e..68720403a3a4 100644
--- a/nixos/tests/bentopdf/nginx.nix
+++ b/nixos/tests/bentopdf/nginx.nix
@@ -18,7 +18,7 @@ import ../make-test-python.nix (
     testScript = ''
       machine.wait_for_unit("nginx.service")
       machine.wait_for_open_port(80)
-      assert "<title>BentoPDF - The Privacy First PDF Toolkit</title>" in machine.succeed("curl --fail --show-error --silent --location --insecure http://localhost:80/")
+      assert "<title>PDF Tools</title>" in machine.succeed("curl --fail --show-error --silent --location --insecure http://localhost:80/")
     '';
   }
 )
diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
index 9032644598ab..a8f8afa3b938 100644
--- a/pkgs/by-name/be/bentopdf/package.nix
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -7,18 +7,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bentopdf";
-  # We intentionally don't update the version, due to:
-  # https://github.com/NixOS/nixpkgs/issues/484067
-  # nixpkgs-update: no auto update
-  version = "1.11.2";
+  version = "2.8.6";
 
   src = fetchFromGitHub {
     owner = "alam00000";
     repo = "bentopdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-br4My0Q4zoA+ZIrXM4o4oQjZ7IpSdwg+iKiAUdc2B/s=";
+    hash = "sha256-rbThEonDXFGcudgdMtDrQHq84Wh4IvOZZBn4kXvrhoI=";
   };
-  npmDepsHash = "sha256-UNNNYO7e7qdumI0/ka2ieFZzKURPl1V3981vHCPcVfY=";
+  npmDepsHash = "sha256-RT6ifx24mNfNS8oO93vyW+zbKQGCx21RqBQrAXK8dAY=";
+  npmDepsFetcherVersion = 2;
 
   npmBuildFlags = [
     "--"
