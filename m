From: "Holiu618" <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thonny: 4.1.7 -> 5.0.0
Date: Sun, 18 Oct 2026 07:49:00 +0000
Message-ID: <575517.patch.da00dbd7d3c8@nixpkgs.nixlore.dev>
In-Reply-To: <575517@nixpkgs.nixlore.dev>
References: <575517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575517/commits/da00dbd7d3c872fc6a1e1a52f4ae306d9878debc
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thonny/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index 3c18eb9f0847..8f9a7f6c036e 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "thonny";
-  version = "4.1.7";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thonny";
     repo = "thonny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RnjnXB5jU13uwRpL/Pn14QY7fRbRkq09Vopc3fv+z+Y=";
+    hash = "sha256-gvYf42QHoMHvowSb1nk2/VQmVWaXK+Cb89zqw0BWljo=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     })
   ];
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3.pkgs; [ uv-build ];
 
   dependencies =
     with python3.pkgs;
@@ -54,12 +54,18 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
         pyperclip
         asttokens
         send2trash
+        setuptools
       ]
       ++ lib.optionals stdenv.hostPlatform.isLinux [
         dbus-next
       ]
     );
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '<0.12.0' '<0.13.0'
+  '';
+
   preFixup = ''
     wrapProgram "$out/bin/thonny" \
        --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath ${python3.pkgs.jedi})
