From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] leo3-bin: move to by-name
Date: Thu, 21 Aug 2025 16:51:41 +0000
Message-ID: <435614.patch.85693031b6f7@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/85693031b6f79fa44132f20700ed81c33e0e0f39
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/leo3/binary.nix             | 36 -------------------
 pkgs/by-name/le/leo3-bin/package.nix          | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/leo3/binary.nix
 create mode 100644 pkgs/by-name/le/leo3-bin/package.nix

diff --git a/pkgs/applications/science/logic/leo3/binary.nix b/pkgs/applications/science/logic/leo3/binary.nix
deleted file mode 100644
index cf0c9ba0806e..000000000000
--- a/pkgs/applications/science/logic/leo3/binary.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  openjdk,
-  runtimeShell,
-}:
-stdenv.mkDerivation rec {
-  pname = "leo3";
-  version = "1.2";
-
-  src = fetchurl {
-    url = "https://github.com/leoprover/Leo-III/releases/download/v${version}/leo3.jar";
-    sha256 = "1lgwxbr1rnk72rnvc8raq5i1q71ckhn998pwd9xk6zf27wlzijk7";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p "$out"/{bin,lib/java/leo3}
-    cp "${src}" "$out/lib/java/leo3/leo3.jar"
-    echo "#!${runtimeShell}" > "$out/bin/leo3"
-    echo "'${openjdk}/bin/java' -jar '$out/lib/java/leo3/leo3.jar' \"\$@\""  >> "$out/bin/leo3"
-    chmod a+x "$out/bin/leo3"
-  '';
-
-  meta = with lib; {
-    description = "Automated theorem prover for classical higher-order logic with choice";
-    mainProgram = "leo3";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.bsd3;
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-    homepage = "https://page.mi.fu-berlin.de/lex/leo3/";
-  };
-}
diff --git a/pkgs/by-name/le/leo3-bin/package.nix b/pkgs/by-name/le/leo3-bin/package.nix
new file mode 100644
index 000000000000..cf0c9ba0806e
--- /dev/null
+++ b/pkgs/by-name/le/leo3-bin/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openjdk,
+  runtimeShell,
+}:
+stdenv.mkDerivation rec {
+  pname = "leo3";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://github.com/leoprover/Leo-III/releases/download/v${version}/leo3.jar";
+    sha256 = "1lgwxbr1rnk72rnvc8raq5i1q71ckhn998pwd9xk6zf27wlzijk7";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p "$out"/{bin,lib/java/leo3}
+    cp "${src}" "$out/lib/java/leo3/leo3.jar"
+    echo "#!${runtimeShell}" > "$out/bin/leo3"
+    echo "'${openjdk}/bin/java' -jar '$out/lib/java/leo3/leo3.jar' \"\$@\""  >> "$out/bin/leo3"
+    chmod a+x "$out/bin/leo3"
+  '';
+
+  meta = with lib; {
+    description = "Automated theorem prover for classical higher-order logic with choice";
+    mainProgram = "leo3";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.bsd3;
+    maintainers = [ maintainers.raskin ];
+    platforms = platforms.linux;
+    homepage = "https://page.mi.fu-berlin.de/lex/leo3/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c89af425f8dc..1efd523c152a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15081,8 +15081,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml camlp4;
   };
 
-  leo3-bin = callPackage ../applications/science/logic/leo3/binary.nix { };
-
   prooftree = callPackage ../applications/science/logic/prooftree {
     ocamlPackages = ocaml-ng.ocamlPackages_4_12;
   };
