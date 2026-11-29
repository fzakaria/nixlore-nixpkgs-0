From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponysay: refactor; add ulysseszhan to maintainers
Date: Sun, 29 Nov 2026 06:18:02 +0000
Message-ID: <594908.patch.b0bf748dd97a@nixpkgs.nixlore.dev>
In-Reply-To: <594908@nixpkgs.nixlore.dev>
References: <594908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594908/commits/b0bf748dd97adc110404bfbde26f12637857cfa5
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/po/ponysay/package.nix | 57 ++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/po/ponysay/package.nix b/pkgs/by-name/po/ponysay/package.nix
index b121b0c2cb2c..89454af807e4 100644
--- a/pkgs/by-name/po/ponysay/package.nix
+++ b/pkgs/by-name/po/ponysay/package.nix
@@ -4,50 +4,71 @@
   fetchFromGitHub,
   python3,
   texinfo,
-  makeWrapper,
+  versionCheckHook,
+  enableUnfree ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ponysay";
+  # Unstable for compatibility with new Python: https://github.com/erkin/ponysay/issues/295
   version = "3.0.3-unstable-2021-03-27";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "erkin";
     repo = "ponysay";
     rev = "8a2c71416e70e4e7b0931917ebfd6479f51ddf9a";
-    sha256 = "sha256-LNc83E+7NFYYILORElNlYC7arQKGUJHv6phu+vM5xpQ=";
+    hash = "sha256-LNc83E+7NFYYILORElNlYC7arQKGUJHv6phu+vM5xpQ=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
+  nativeBuildInputs = [
     python3
     texinfo
   ];
+  buildInputs = [ python3 ];
+
+  postPatch = ''
+    patchShebangs --build .
+    substituteInPlace src/balloon.py --replace-fail \
+        $'\'\'\'\n        Constructor' \
+        $'r\'\'\'\n        Constructor'
+  '';
+
+  setupFlags = [
+    "--prefix=${placeholder "out"}"
+    "--freedom=${if enableUnfree then "partial" else "strict"}"
+    "--with-shared-cache=${placeholder "out"}/share/ponysay"
+    "--with-bash"
+  ];
 
-  inherit python3;
+  buildPhase = ''
+    runHook preBuild
+
+    python3 setup.py "''${setupFlags[@]}" build
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    find -type f -name "*.py" | xargs sed -i "s@/usr/bin/env python3@$python3/bin/python3@g"
-    substituteInPlace setup.py --replace \
-        "fileout.write(('#!/usr/bin/env %s\n' % env).encode('utf-8'))" \
-        "fileout.write(('#!%s/bin/%s\n' % (os.environ['python3'], env)).encode('utf-8'))"
-    substituteInPlace src/balloon.py --replace-fail \
-        $'\'\'\'\n        Constructor' \
-        $'r\'\'\'\n        Constructor'
-    python3 setup.py --prefix=$out --freedom=partial install \
-        --with-shared-cache=$out/share/ponysay \
-        --with-bash
+    python3 setup.py "''${setupFlags[@]}" prebuilt
 
     runHook postInstall
   '';
 
+  doInstallCheck = false; # set to true when updated to a stable version
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Cowsay reimplementation for ponies";
-    homepage = "https://github.com/erkin/ponysay";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
+    homepage = "https://erkin.party/ponysay/";
+    changelog = "https://github.com/erkin/ponysay/blob/${finalAttrs.src.rev}/CHANGELOG";
+    # Some pony images restrict commercial redistribution; see COPYING.
+    license = [ lib.licenses.gpl3Plus ] ++ lib.optional enableUnfree lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
     platforms = lib.platforms.unix;
   };
 })
