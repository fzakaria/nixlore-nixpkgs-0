From: "Nick Novitski" <git@nicknovitski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoctor-with-extensions: fix and test diagram generation
Date: Mon, 13 Jul 2026 19:58:23 +0000
Message-ID: <541579.patch.9b482a5d7904@nixpkgs.nixlore.dev>
In-Reply-To: <541579@nixpkgs.nixlore.dev>
References: <541579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541579/commits/9b482a5d7904af6f16a47e7614b665836103b8a6
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../as/asciidoctor-with-extensions/Gemfile    |  2 +
 .../asciidoctor-with-extensions/Gemfile.lock  | 21 ++++--
 .../as/asciidoctor-with-extensions/gemset.nix | 69 +++++++++++++++----
 .../asciidoctor-with-extensions/package.nix   | 25 ++++---
 .../as/asciidoctor-with-extensions/test.adoc  | 27 ++++++++
 5 files changed, 116 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/as/asciidoctor-with-extensions/test.adoc

diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
index ac66194cf035..951d2387eb5e 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
@@ -2,6 +2,8 @@ source 'https://rubygems.org'
 gem 'asciidoctor'
 gem 'asciidoctor-bibtex'
 gem 'asciidoctor-diagram'
+gem 'asciidoctor-diagram-ditaamini'
+gem 'asciidoctor-diagram-plantuml'
 gem 'asciidoctor-epub3'
 gem 'asciidoctor-html5s'
 gem 'asciidoctor-multipage'
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
index 248f299686d5..f949e33c3376 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
@@ -15,6 +15,11 @@ GEM
     asciidoctor-diagram (3.2.1)
       asciidoctor (>= 1.5.7, < 3.x)
       rexml
+    asciidoctor-diagram-batik (1.19)
+    asciidoctor-diagram-ditaamini (1.0.3)
+    asciidoctor-diagram-plantuml (1.2026.2)
+      asciidoctor-diagram (~> 3.2, >= 3.2.1)
+      asciidoctor-diagram-batik (~> 1.17)
     asciidoctor-epub3 (2.3.0)
       asciidoctor (~> 2.0)
       gepub (~> 1.0.0)
@@ -55,7 +60,7 @@ GEM
       citeproc (~> 1.0, >= 1.0.9)
       csl (~> 1.6)
     coderay (1.1.3)
-    concurrent-ruby (1.3.6)
+    concurrent-ruby (1.3.7)
     csl (1.6.0)
       namae (~> 1.0)
       rexml
@@ -70,18 +75,18 @@ GEM
       nokogiri (>= 1.8.2, < 2.0)
       rubyzip (> 1.1.1, < 2.4)
     hashery (2.1.2)
-    json (2.19.5)
+    json (2.21.1)
     latex-decode (0.4.2)
     logger (1.7.0)
     matrix (0.4.3)
     mime-types (3.7.0)
       logger
       mime-types-data (~> 3.2025, >= 3.2025.0507)
-    mime-types-data (3.2026.0414)
+    mime-types-data (3.2026.0701)
     mini_portile2 (2.8.9)
     namae (1.2.0)
       racc (~> 1.7)
-    nokogiri (1.19.3)
+    nokogiri (1.19.4)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
     observer (0.1.2)
@@ -121,7 +126,8 @@ GEM
     rb-inotify (0.11.1)
       ffi (~> 1.0)
     rexml (3.4.4)
-    rouge (4.7.0)
+    rouge (5.0.0)
+      strscan (~> 3.1)
     ruby-rc4 (0.1.5)
     rubyzip (2.3.2)
     sass (3.7.4)
@@ -130,9 +136,10 @@ GEM
       rb-fsevent (~> 0.9, >= 0.9.4)
       rb-inotify (~> 0.9, >= 0.9.7)
     stringio (3.2.0)
+    strscan (3.1.8)
     text-hyphen (1.5.0)
     thread_safe (0.3.6)
-    tilt (2.7.0)
+    tilt (2.8.0)
     time (0.4.2)
       date
     treetop (1.6.18)
@@ -147,6 +154,8 @@ DEPENDENCIES
   asciidoctor
   asciidoctor-bibtex
   asciidoctor-diagram
+  asciidoctor-diagram-ditaamini
+  asciidoctor-diagram-plantuml
   asciidoctor-epub3
   asciidoctor-html5s
   asciidoctor-multipage
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix b/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
index 63fae273899a..5a6c51433289 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
@@ -71,6 +71,40 @@
     };
     version = "3.2.1";
   };
+  asciidoctor-diagram-batik = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jjrz9pzlckmk8c49zkmymbiwjyc9yn3ngn8gqb2xz8k74ag8vfi";
+      type = "gem";
+    };
+    version = "1.19";
+  };
+  asciidoctor-diagram-ditaamini = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "13h65bfbq7hc7z3kqn0m28w9c6ap7fikpjcvsdga6jg01slb4c56";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  asciidoctor-diagram-plantuml = {
+    dependencies = [
+      "asciidoctor-diagram"
+      "asciidoctor-diagram-batik"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0brwrasp0jsycpfia7n8jslf03csj7nwxr199r2v3f7s5pnhvlq6";
+      type = "gem";
+    };
+    version = "1.2026.2";
+  };
   asciidoctor-epub3 = {
     dependencies = [
       "asciidoctor"
@@ -218,10 +252,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1aymcakhzl83k77g2f2krz07bg1cbafbcd2ghvwr4lky3rz86mkb";
+      sha256 = "1c2i64xsd35vijnb50rxb70g508s0x674xi0qpyyb8jy7bncl4j4";
       type = "gem";
     };
-    version = "1.3.6";
+    version = "1.3.7";
   };
   csl = {
     dependencies = [
@@ -318,10 +352,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n9ch455pnvl9vxs2f3j77bpdmxg5g3mn3vyr9wxa0a87raii2i1";
+      sha256 = "10q54a0dkm0050n0zzqiv2ln8w931wszybbhym1i8r4mbpvkv90k";
       type = "gem";
     };
-    version = "2.19.5";
+    version = "2.21.1";
   };
   latex-decode = {
     groups = [ "default" ];
@@ -372,10 +406,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k28j6ww8rf43r5i8278jvm2cq3pnzsvqm7yqpb4p93kadjlq726";
+      sha256 = "03vkd9g09jnxsp8mdacvjbplrrqfl5l26n50kd4kdn49zghi326d";
       type = "gem";
     };
-    version = "3.2026.0414";
+    version = "3.2026.0701";
   };
   mini_portile2 = {
     groups = [ "default" ];
@@ -407,10 +441,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s30b7h7qpyim30m8060xs415mbr3ci7i5hdg09chh1aqfx2qcbq";
+      sha256 = "1d9safb4dly6qmc2g06444l0zifby52yy6j1a5fa1g4j3ihm3jah";
       type = "gem";
     };
-    version = "1.19.3";
+    version = "1.19.4";
   };
   observer = {
     groups = [ "default" ];
@@ -613,14 +647,15 @@
     version = "3.4.4";
   };
   rouge = {
+    dependencies = [ "strscan" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fd77qcz603mli4lyi97cjzkv02hsfk60m495qv5qcn02mkqk9fv";
+      sha256 = "1g2y2z07niw4ylbgf6zr6a7kjaqbaqxn98xwff58zf4w5yx9ppp2";
       type = "gem";
     };
-    version = "4.7.0";
+    version = "5.0.0";
   };
   ruby-rc4 = {
     groups = [ "default" ];
@@ -677,6 +712,16 @@
     };
     version = "3.2.0";
   };
+  strscan = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17k75zrwf4ag9yl9wjjkcb90zrm4r5jigdzv3zr5jm9239hxpqma";
+      type = "gem";
+    };
+    version = "3.1.8";
+  };
   text-hyphen = {
     groups = [ "default" ];
     platforms = [ ];
@@ -702,10 +747,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cvaikq1dcbfl008i16c1pi1gmdax7vfkvmhch64jdkakyk9nnqd";
+      sha256 = "089pvsdyf8krrhzavqm1lq4yqf79valiklnn290y1qbgf6r2wixs";
       type = "gem";
     };
-    version = "2.7.0";
+    version = "2.8.0";
   };
   time = {
     dependencies = [ "date" ];
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/package.nix b/pkgs/by-name/as/asciidoctor-with-extensions/package.nix
index c39ed47258ad..70e15e12ee8e 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/package.nix
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/package.nix
@@ -3,17 +3,13 @@
   bundlerApp,
   bundlerUpdateScript,
   makeWrapper,
+  runCommandLocal,
+  asciidoctor-with-extensions,
   withJava ? true,
   jre, # Used by asciidoctor-diagram for ditaa and PlantUML
 }:
 
 let
-  path = lib.makeBinPath (lib.optional withJava jre);
-in
-bundlerApp rec {
-  pname = "asciidoctor";
-  gemdir = ./.;
-
   exes = [
     "asciidoctor"
     "asciidoctor-epub3"
@@ -22,18 +18,27 @@ bundlerApp rec {
     "asciidoctor-reducer"
     "asciidoctor-revealjs"
   ];
+in
+bundlerApp {
+  pname = "asciidoctor";
+  gemdir = ./.;
+  inherit exes;
 
   nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = lib.optionalString (path != "") (
+  postBuild = lib.optionalString withJava (
     lib.concatMapStrings (exe: ''
-      wrapProgram $out/bin/${exe} \
-        --prefix PATH : ${path}
+      wrapProgram $out/bin/${exe} --set JAVA_HOME ${jre.home}
     '') exes
   );
 
   passthru = {
     updateScript = bundlerUpdateScript "asciidoctor-with-extensions";
+    tests.generate-diagram =
+      runCommandLocal "asciidoctor-diagram" { nativeBuildInputs = [ asciidoctor-with-extensions ]; }
+        ''
+          asciidoctor -r asciidoctor-diagram --destination-dir "$out" ${./test.adoc}
+          [ -f "$out/ditaa.png" ]
+        '';
   };
 
   meta = {
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/test.adoc b/pkgs/by-name/as/asciidoctor-with-extensions/test.adoc
new file mode 100644
index 000000000000..24d847d4d35d
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/test.adoc
@@ -0,0 +1,27 @@
+[ditaa, "ditaa"]
+....
+                   +-------------+
+                   | Asciidoctor |-------+
+                   |   diagram   |       |
+                   +-------------+       | PNG out
+                       ^                 |
+                       | ditaa in        |
+                       |                 v
+ +--------+   +--------+----+    /---------------\
+ |        | --+ Asciidoctor +--> |               |
+ |  Text  |   +-------------+    |   Beautiful   |
+ |Document|   |   !magic!   |    |    Output     |
+ |     {d}|   |             |    |               |
+ +---+----+   +-------------+    \---------------/
+     :                                   ^
+     |          Lots of work             |
+     +-----------------------------------+
+....
+
+[plantuml, "plantuml"]
+....
+User -> (Start)
+User --> (Use the 😸 application) : Label
+
+:Main Admin: ---> (Use the application) : Another label
+....
