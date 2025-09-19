From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-kadmin-rs: 0.6.1 -> 0.6.2
Date: Fri, 19 Sep 2025 14:39:18 +0000
Message-ID: <444364.patch.213cca7628cc@nixpkgs.nixlore.dev>
In-Reply-To: <444364@nixpkgs.nixlore.dev>
References: <444364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444364/commits/213cca7628cc386d5b0ec8c2f12c7ddc9572dd42
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 .../python-modules/python-kadmin-rs/default.nix      | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
index c4f18d0f4e09..2faaef303eb4 100644
--- a/pkgs/development/python-modules/python-kadmin-rs/default.nix
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -17,25 +17,19 @@
 
 buildPythonPackage rec {
   pname = "python-kadmin-rs";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "authentik-community";
     repo = "kadmin-rs";
     rev = "kadmin/version/${version}";
-    hash = "sha256-FEOWsUQhLXU1xqaTLe6GKO1OYi5fVDyT1dowiAyzbGI=";
+    hash = "sha256-0YE9LGrc0qUhbNBEXqiaPZM5kwW1JkL+RHkDi16msog=";
   };
 
-  postPatch = ''
-    # https://github.com/authentik-community/kadmin-rs/issues/213
-    substituteInPlace kadmin-sys/build.rs \
-      --replace-fail 'bindgen::builder()' 'bindgen::builder().allowlist_type("krb5_boolean")'
-  '';
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-tvjwNfjMc8k4GK9rZXFG9CfcSlUW/B95YimLtH4iEbM=";
+    hash = "sha256-Cnn8C3Wdwl4ZS7mDKRxuK30lr2ympOcmqKPIL59RKxk=";
   };
 
   buildInputs = [
