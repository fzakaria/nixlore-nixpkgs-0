From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: fix libnss3.so lookup in lok
Date: Tue, 08 Dec 2026 15:58:06 +0000
Message-ID: <599420.patch.c393a98010c3@nixpkgs.nixlore.dev>
In-Reply-To: <599420@nixpkgs.nixlore.dev>
References: <599420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599420/commits/c393a98010c38a514cfb8144db676723a5a3452a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lok` dlopens `libnss3.so` with it's bare name, causing `lok` to
fail (and consequently `gotenberg`):

```
error: failed to initialize LibreOfficeKit: disable NSS HTTP fetches:
open libnss3.so: libnss3.so: cannot open shared object file: No such
file or directory
```

(cherry picked from commit 3e76b391b0ca03f6886d0d31e471a58303f37b0b)
---
 pkgs/by-name/go/gotenberg/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index ab274f41f651..2e8bac3865d3 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -10,6 +10,7 @@
   liberation_ttf_v2,
   nixosTests,
   nix-update-script,
+  nss,
 }:
 let
   fontsConf = makeFontsConf { fontDirectories = [ liberation_ttf_v2 ]; };
@@ -28,6 +29,11 @@ let
 
     patches = [ ./lok-script-xlb-writable.patch ];
 
+    postPatch = ''
+      substituteInPlace pkg/lok/internal/cgo/lokbridge.c \
+        --replace-fail 'dlopen("libnss3.so",' 'dlopen("${lib.getLib nss}/lib/libnss3.so",'
+    '';
+
     vendorHash = "sha256-lFHOhmkkcCuh8apZZURReuYhPPSasgpyifWLDPMXIOg=";
 
     buildInputs = [ libreoffice-unwrapped ];
