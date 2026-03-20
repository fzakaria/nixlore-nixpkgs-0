From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxytunnel: init at 1.12.3
Date: Fri, 20 Mar 2026 09:37:58 +0000
Message-ID: <501526.c4096858551@nixpkgs.nixlore.dev>
In-Reply-To: <501526@nixpkgs.nixlore.dev>
References: <501526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501526#issuecomment-4096858551
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would do it like this (also it builds fine on darwin):

```diff
diff --git i/pkgs/by-name/pr/proxytunnel/package.nix w/pkgs/by-name/pr/proxytunnel/package.nix
index 5eef7d6d320b..7f1af08492f5 100644
--- i/pkgs/by-name/pr/proxytunnel/package.nix
+++ w/pkgs/by-name/pr/proxytunnel/package.nix
@@ -1,15 +1,19 @@
 {
-  config,
   lib,
   stdenv,
-  openssl,
   fetchFromGitHub,
+  openssl,
+  asciidoc,
+  xmlto,
+  docbook-xsl-nons,
+  docbook_xml_dtd_45,
   versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxytunnel";
   version = "1.12.3";
+
   src = fetchFromGitHub {
     owner = "proxytunnel";
     repo = finalAttrs.pname;
@@ -17,29 +21,28 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+IRbL3VcnW+uYLIkwvaFJ8zBYbQAkqmzVluDsCrdURk=";
   };
 
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+
   buildInputs = [ openssl ];
 
-  # `makeFlags` doesn't like the space inside `optflags` and cannot be used here.
-  buildPhase =
-    let
-      optflags = "-DUSE_SSL -DHAVE_GETOPT_LONG -DSETPROCTITLE -DSPT_TYPE=2";
-    in
-    ''
-      make OPTFLAGS="${optflags}"
-    '';
+  nativeBuildInputs = [
+    asciidoc
+    xmlto
+    docbook-xsl-nons
+    docbook_xml_dtd_45
+  ];
+
+  doInstallCheck = true;
 
-  installPhase = ''
-    mkdir -p $out/bin
-    mv ./proxytunnel $out/bin
-  '';
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
+    mainProgram = "proxytunnel";
     homepage = "http://proxytunnel.sf.net/";
     description = "Stealth tunneling through HTTP(S) proxies";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Only;
-    changelog = "https://github.com/proxytunnel/${finalAttrs.pname}/blob/v${finalAttrs.version}/CHANGES";
+    changelog = "https://github.com/proxytunnel/proxytunnel/raw/v${finalAttrs.version}/CHANGES";
     maintainers = with lib.maintainers; [
       lenianiva
     ];

```
