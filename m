From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_ejabberd:_26.02_=E2=86=92_26.03?=
Date: Sat, 28 Mar 2026 05:53:44 +0000
Message-ID: <504293.patch.c58471603897@nixpkgs.nixlore.dev>
In-Reply-To: <504293@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293/commits/c58471603897254dc470e67f7cc72f66a2ae583d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix    |   5 +-
 pkgs/by-name/ej/ejabberd/rebar-deps.nix | 138 +++++++++---------------
 2 files changed, 55 insertions(+), 88 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 383bdcf4417d..bdec28abbf8a 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -76,7 +76,6 @@ let
     builder = lib.makeOverridable buildRebar3;
 
     overrides = final: prev: {
-      jiffy = prev.jiffy.override { buildPlugins = [ beamPackages.pc ]; };
       cache_tab = prev.cache_tab.override { buildPlugins = [ beamPackages.pc ]; };
       mqtree = prev.mqtree.override { buildPlugins = [ beamPackages.pc ]; };
       stringprep = prev.stringprep.override { buildPlugins = [ beamPackages.pc ]; };
@@ -140,7 +139,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ejabberd";
-  version = "26.02";
+  version = "26.03";
 
   nativeBuildInputs = [
     makeWrapper
@@ -170,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "processone";
     repo = "ejabberd";
     tag = finalAttrs.version;
-    hash = "sha256-izP7Rz65Lr4LDOCzZPdDWb3TyXDSTd/8gOPSfovVGM8=";
+    hash = "sha256-M38niXEW++SPAvqQ2cqEd23+w7lBDO5EPgu/QRdYbXo=";
   };
 
   passthru.tests = {
diff --git a/pkgs/by-name/ej/ejabberd/rebar-deps.nix b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
index f8cb854d44d6..8c09cf4bd54e 100644
--- a/pkgs/by-name/ej/ejabberd/rebar-deps.nix
+++ b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
@@ -12,53 +12,23 @@ in
 let
   self = packages // (overrides self packages);
   packages = with self; {
-    unicode_util_compat = builder {
-      name = "unicode_util_compat";
-      version = "0.7.1";
-      src = fetchHex {
-        pkg = "unicode_util_compat";
-        version = "0.7.1";
-        sha256 = "sha256-s6kXhUzjriM2GXRK0eAQLgVnMTZ3b7L6diNPPgOyNkI=";
-      };
-      beamDeps = [ ];
-    };
-    jiffy = builder {
-      name = "jiffy";
-      version = "1.1.2";
-      src = fetchHex {
-        pkg = "jiffy";
-        version = "1.1.2";
-        sha256 = "sha256-u2G8Qqcgu9M8sJpBDki7eaYQEsdMuLPnXybZiEhc84E=";
-      };
-      beamDeps = [ ];
-    };
-    base64url = builder {
-      name = "base64url";
-      version = "1.0.1";
-      src = fetchHex {
-        pkg = "base64url";
-        version = "1.0.1";
-        sha256 = "sha256-+bOt1HMaAqmwQQOYtHWzPnVmppU2Ujemve4btEdxn1w=";
-      };
-      beamDeps = [ ];
-    };
     yconf = builder {
       name = "yconf";
-      version = "1.0.22";
+      version = "1.0.23";
       src = fetchHex {
         pkg = "yconf";
-        version = "1.0.22";
-        sha256 = "sha256-rKg0V86r5wdWSEtch7p7GVX1EdSZFoaH6uqnwwDoV/E=";
+        version = "1.0.23";
+        sha256 = "sha256-JbTft1MoAmrKp3TPXG+4fUi1XuvOYw3aozYkQdrDFDc=";
       };
       beamDeps = [ fast_yaml ];
     };
     xmpp = builder {
       name = "xmpp";
-      version = "1.12.0";
+      version = "1.13.1";
       src = fetchHex {
         pkg = "xmpp";
-        version = "1.12.0";
-        sha256 = "sha256-AUuuc2WfuiVncesAe8U0hhiscn3R0QuasVqf74cWIsg=";
+        version = "1.13.1";
+        sha256 = "sha256-oCTu98y094uftS431jhaV73RUL515Q1Ru8uvOamriD0=";
       };
       beamDeps = [
         ezlib
@@ -71,11 +41,11 @@ let
     };
     stun = builder {
       name = "stun";
-      version = "1.2.21";
+      version = "1.2.22";
       src = fetchHex {
         pkg = "stun";
-        version = "1.2.21";
-        sha256 = "sha256-PX/o77nQWyQKaqmmv4uLe/8tgCiV0XBEPFiJh9weEtk=";
+        version = "1.2.22";
+        sha256 = "sha256-NAi0sR1SN6CI9TsmCgaUDDCxb0pICUiS1qkgThZDGIo=";
       };
       beamDeps = [
         fast_tls
@@ -84,11 +54,11 @@ let
     };
     stringprep = builder {
       name = "stringprep";
-      version = "1.0.33";
+      version = "1.0.34";
       src = fetchHex {
         pkg = "stringprep";
-        version = "1.0.33";
-        sha256 = "sha256-lvizC8UIh/YFsztGvKHSSMGah5MZuMSCeQ47TaXamMA=";
+        version = "1.0.34";
+        sha256 = "sha256-J+eOo3GIF2TgVvvoRdOtMEdA/14xMbwfOKZvC6qMm0c=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -114,23 +84,23 @@ let
     };
     p1_utils = builder {
       name = "p1_utils";
-      version = "1.0.28";
+      version = "1.0.29";
       src = fetchHex {
         pkg = "p1_utils";
-        version = "1.0.28";
-        sha256 = "sha256-xJvUS8SkCtmWaRr4Jt1+CqVtTQzXMIFxkKH4TRp/ADM=";
+        version = "1.0.29";
+        sha256 = "sha256-IHFCHK21uP/xFOkdTZRPFIUcMyOR9uk/xQEarWSr4bk=";
       };
       beamDeps = [ ];
     };
     p1_pgsql = builder {
       name = "p1_pgsql";
-      version = "1.1.38";
+      version = "1.1.41";
       src = fetchHex {
         pkg = "p1_pgsql";
-        version = "1.1.38";
-        sha256 = "sha256-Bs9kQwCBeOujh7ou6STTYgBBuuTaGyyWloAoSgXMdZ4=";
+        version = "1.1.41";
+        sha256 = "sha256-Ju4quj1FBGTt1LP/nassalP8ILv9Mwppc5grkGUEoXI=";
       };
-      beamDeps = [ xmpp ];
+      beamDeps = [ stringprep ];
     };
     p1_oauth2 = builder {
       name = "p1_oauth2";
@@ -144,37 +114,35 @@ let
     };
     p1_mysql = builder {
       name = "p1_mysql";
-      version = "1.0.27";
+      version = "1.0.28";
       src = fetchHex {
         pkg = "p1_mysql";
-        version = "1.0.27";
-        sha256 = "sha256-BmBR8kACenZzJUfmnZagl05w3BTe2UU77yYyIYQe2ps=";
+        version = "1.0.28";
+        sha256 = "sha256-bk0A6OzlBbpQkcjas67+QVzy2Db/OVCDRMNSezZtmRk=";
       };
       beamDeps = [ ];
     };
     p1_acme = builder {
       name = "p1_acme";
-      version = "1.0.30";
+      version = "1.0.31";
       src = fetchHex {
         pkg = "p1_acme";
-        version = "1.0.30";
-        sha256 = "sha256-KTXiCRa4BtOxFmlTpNkKaQ/YB4EJYUD+XKH2XVnr1oo=";
+        version = "1.0.31";
+        sha256 = "sha256-m1kiqQq5TaWInmTeXMrTrcbmim08P7cI3VA3V7Iy2xw=";
       };
       beamDeps = [
-        base64url
         idna
-        jiffy
         jose
         yconf
       ];
     };
     mqtree = builder {
       name = "mqtree";
-      version = "1.0.19";
+      version = "1.0.20";
       src = fetchHex {
         pkg = "mqtree";
-        version = "1.0.19";
-        sha256 = "sha256-yBBlcVxJoYgoEvgKWuLYQugN0/LRMFMN81mQJIv4zjw=";
+        version = "1.0.20";
+        sha256 = "sha256-XsDge5xIp4QGSWAL+W4UC0++nlAX4d3T6JjhXAo4PtA=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -200,61 +168,61 @@ let
     };
     idna = builder {
       name = "idna";
-      version = "6.1.1";
+      version = "7.1.0";
       src = fetchHex {
         pkg = "idna";
-        version = "6.1.1";
-        sha256 = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
+        version = "7.1.0";
+        sha256 = "sha256-aulZoCW/Nt9hqMq4UI2WVIkbVCaoTETYLer/1t34xx8=";
       };
-      beamDeps = [ unicode_util_compat ];
+      beamDeps = [ ];
     };
     fast_yaml = builder {
       name = "fast_yaml";
-      version = "1.0.39";
+      version = "1.0.40";
       src = fetchHex {
         pkg = "fast_yaml";
-        version = "1.0.39";
-        sha256 = "sha256-JMe5q54rkmnWTkX0oqEoCWatsX0x5jNlz9PuJ3+wp40=";
+        version = "1.0.40";
+        sha256 = "sha256-J3BcKZAsHG8yaLqb84fV+pKLLmVbUxEPpHuOR20ys4Y=";
       };
       beamDeps = [ p1_utils ];
     };
     fast_xml = builder {
       name = "fast_xml";
-      version = "1.1.57";
+      version = "1.1.58";
       src = fetchHex {
         pkg = "fast_xml";
-        version = "1.1.57";
-        sha256 = "sha256-7sNOkK2sr+Rn1d2rY1oBTe1zuYtAYVVLLRlyFz2SnDk=";
+        version = "1.1.58";
+        sha256 = "sha256-o21uA6OYxTuhiekSv0x1WaNwSsY8UFDxJtR0FAGLTKA=";
       };
       beamDeps = [ p1_utils ];
     };
     fast_tls = builder {
       name = "fast_tls";
-      version = "1.1.25";
+      version = "1.1.26";
       src = fetchHex {
         pkg = "fast_tls";
-        version = "1.1.25";
-        sha256 = "sha256-WeGDtXQOZw4CuKpr5nO153eeX+W/zGef4tSZPRlJqCE=";
+        version = "1.1.26";
+        sha256 = "sha256-aw1N0jCQN1Zeuqms858CgI9fghWjkQGh2jPCpbG1mz8=";
       };
       beamDeps = [ p1_utils ];
     };
     ezlib = builder {
       name = "ezlib";
-      version = "1.0.15";
+      version = "1.0.16";
       src = fetchHex {
         pkg = "ezlib";
-        version = "1.0.15";
-        sha256 = "sha256-3RS6bBJSGvXP5pI+c+PVRfSgiX3Ga/q1KH+7euOWLqs=";
+        version = "1.0.16";
+        sha256 = "sha256-tIGVQEA9Hst+rmRf3/FCqNsrR22JMojTm6u5KSIlBAU=";
       };
       beamDeps = [ p1_utils ];
     };
     esip = builder {
       name = "esip";
-      version = "1.0.59";
+      version = "1.0.60";
       src = fetchHex {
         pkg = "esip";
-        version = "1.0.59";
-        sha256 = "sha256-C98uPDSdwLFE8XMVAynmdcalGsRz16Cy42IkX6rT++Y=";
+        version = "1.0.60";
+        sha256 = "sha256-BgTL1LvI2hWSwAgwz+MGIM5PZlurEZnRSjtF+v0DFE8=";
       };
       beamDeps = [
         fast_tls
@@ -294,21 +262,21 @@ let
     };
     eimp = builder {
       name = "eimp";
-      version = "1.0.26";
+      version = "1.0.27";
       src = fetchHex {
         pkg = "eimp";
-        version = "1.0.26";
-        sha256 = "sha256-2W1OhXK538QPJx5H8MsdiEk3O8mKISIyaHgXZe1SBEw=";
+        version = "1.0.27";
+        sha256 = "sha256-PH6D4pO8+vUKG/BU/Etit7jEhKbkIY45dwmk0NhX8/w=";
       };
       beamDeps = [ p1_utils ];
     };
     cache_tab = builder {
       name = "cache_tab";
-      version = "1.0.33";
+      version = "1.0.34";
       src = fetchHex {
         pkg = "cache_tab";
-        version = "1.0.33";
-        sha256 = "sha256-QlgAnrBQsiqr4MhI4jC7pYQBpolcWML/dN+2NePDWQA=";
+        version = "1.0.34";
+        sha256 = "sha256-DbnzF/OUHBfJ+OqBJeJe+ie77Uy/JKQsQm+tp0yCtpI=";
       };
       beamDeps = [ p1_utils ];
     };
