From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] dnstracer: move to by-name
Date: Thu, 21 Aug 2025 08:34:02 +0000
Message-ID: <435514.patch.f5afdf552d73@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/f5afdf552d733e386dd952e0c25f3206fdafdb08
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnstracer/package.nix       | 46 +++++++++++++++++++++
 pkgs/tools/networking/dnstracer/default.nix | 46 ---------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 46 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/dn/dnstracer/package.nix
 delete mode 100644 pkgs/tools/networking/dnstracer/default.nix

diff --git a/pkgs/by-name/dn/dnstracer/package.nix b/pkgs/by-name/dn/dnstracer/package.nix
new file mode 100644
index 000000000000..dcff3ee47780
--- /dev/null
+++ b/pkgs/by-name/dn/dnstracer/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  darwin,
+  perl,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.10";
+  pname = "dnstracer";
+
+  src = fetchurl {
+    url = "https://www.mavetju.org/download/${pname}-${version}.tar.bz2";
+    sha256 = "089bmrjnmsga2n0r4xgw4bwbf41xdqsnmabjxhw8lngg2pns1kb4";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    perl # for pod2man
+  ];
+
+  setOutputFlags = false;
+
+  installPhase = ''
+    install -Dm755 -t $out/bin dnstracer
+    install -Dm755 -t $man/share/man/man8 dnstracer.8
+  '';
+
+  buildInputs = [ ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.libresolv ];
+
+  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-lresolv";
+
+  meta = with lib; {
+    description = "Determines where a given Domain Name Server (DNS) gets its information from, and follows the chain of DNS servers back to the servers which know the data";
+    homepage = "http://www.mavetju.org/unix/general.php";
+    license = licenses.bsd2;
+    maintainers = [ ];
+    platforms = platforms.all;
+    mainProgram = "dnstracer";
+  };
+}
diff --git a/pkgs/tools/networking/dnstracer/default.nix b/pkgs/tools/networking/dnstracer/default.nix
deleted file mode 100644
index e182a086771d..000000000000
--- a/pkgs/tools/networking/dnstracer/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libresolv,
-  perl,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.10";
-  pname = "dnstracer";
-
-  src = fetchurl {
-    url = "https://www.mavetju.org/download/${pname}-${version}.tar.bz2";
-    sha256 = "089bmrjnmsga2n0r4xgw4bwbf41xdqsnmabjxhw8lngg2pns1kb4";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  nativeBuildInputs = [
-    perl # for pod2man
-  ];
-
-  setOutputFlags = false;
-
-  installPhase = ''
-    install -Dm755 -t $out/bin dnstracer
-    install -Dm755 -t $man/share/man/man8 dnstracer.8
-  '';
-
-  buildInputs = [ ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libresolv ];
-
-  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-lresolv";
-
-  meta = with lib; {
-    description = "Determines where a given Domain Name Server (DNS) gets its information from, and follows the chain of DNS servers back to the servers which know the data";
-    homepage = "http://www.mavetju.org/unix/general.php";
-    license = licenses.bsd2;
-    maintainers = [ ];
-    platforms = platforms.all;
-    mainProgram = "dnstracer";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e768b65c83f3..a17d56e1c818 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15957,10 +15957,6 @@ with pkgs;
 
   compressDrvWeb = callPackage ../build-support/compress-drv/web.nix { };
 
-  dnstracer = callPackage ../tools/networking/dnstracer {
-    inherit (darwin) libresolv;
-  };
-
   diceware = with python3Packages; toPythonApplication diceware;
 
   xml2rfc = with python3Packages; toPythonApplication xml2rfc;
