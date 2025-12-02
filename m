From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] maintainers: drop nequissimus
Date: Tue, 02 Dec 2025 20:48:33 +0000
Message-ID: <467259.patch.3b1e37dce888@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259/commits/3b1e37dce8887648d21ff9149e880e7ac9bd7e7e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reacted to 3 out of 375 maintainer pings in the least 180 days.
---
 maintainers/github-teams.json                               | 1 -
 maintainers/maintainer-list.nix                             | 6 ------
 nixos/tests/docker.nix                                      | 1 -
 nixos/tests/env.nix                                         | 3 ---
 nixos/tests/git/hub.nix                                     | 3 ---
 nixos/tests/kafka/base.nix                                  | 3 ---
 nixos/tests/kernel-generic/default.nix                      | 1 -
 nixos/tests/minecraft-server.nix                            | 1 -
 nixos/tests/shadow.nix                                      | 3 ---
 nixos/tests/xmonad.nix                                      | 1 -
 nixos/tests/xterm.nix                                       | 3 ---
 nixos/tests/zookeeper.nix                                   | 1 -
 pkgs/by-name/co/coursier/package.nix                        | 1 -
 pkgs/by-name/fa/fastJson/package.nix                        | 1 -
 pkgs/by-name/gi/gitmoji-cli/package.nix                     | 1 -
 pkgs/by-name/ht/httpstat/package.nix                        | 1 -
 pkgs/by-name/je/jenkins/package.nix                         | 1 -
 pkgs/by-name/na/nano/package.nix                            | 1 -
 pkgs/by-name/na/nanorc/package.nix                          | 1 -
 pkgs/by-name/oh/oh-my-zsh/package.nix                       | 1 -
 pkgs/by-name/sb/sbt-extras/package.nix                      | 1 -
 pkgs/by-name/xt/xterm/package.nix                           | 1 -
 pkgs/development/compilers/scala/2.x.nix                    | 1 -
 .../python-modules/protobuf3-to-dict/default.nix            | 1 -
 pkgs/development/python-modules/sagemaker/default.nix       | 1 -
 .../python-modules/smdebug-rulesconfig/default.nix          | 1 -
 pkgs/development/tools/ammonite/default.nix                 | 1 -
 pkgs/development/tools/build-managers/sbt/default.nix       | 1 -
 28 files changed, 43 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 3a8e7b351a6b..74d1488b5c36 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -526,7 +526,6 @@
     "members": {
       "K900": 386765,
       "Ma27": 6025220,
-      "NeQuissimus": 628342,
       "TredwellGit": 61860346
     },
     "name": "Linux kernel"
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c6b75ad090d8..6653e4175c2a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18395,12 +18395,6 @@
     githubId = 1771772;
     name = "Alexander Ben Nasrallah";
   };
-  nequissimus = {
-    email = "tim@nequissimus.com";
-    github = "NeQuissimus";
-    githubId = 628342;
-    name = "Tim Steinbach";
-  };
   nerdypepper = {
     email = "nerdy@peppe.rs";
     github = "oppiliappan";
diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
index eb92d6e21b91..4279e190a213 100644
--- a/nixos/tests/docker.nix
+++ b/nixos/tests/docker.nix
@@ -4,7 +4,6 @@
   name = "docker";
   meta = with pkgs.lib.maintainers; {
     maintainers = [
-      nequissimus
       offline
     ];
   };
diff --git a/nixos/tests/env.nix b/nixos/tests/env.nix
index 6e94771b1ff1..ba030cb0c3d9 100644
--- a/nixos/tests/env.nix
+++ b/nixos/tests/env.nix
@@ -1,9 +1,6 @@
 { pkgs, ... }:
 {
   name = "environment";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ nequissimus ];
-  };
 
   nodes.machine =
     { pkgs, lib, ... }:
diff --git a/nixos/tests/git/hub.nix b/nixos/tests/git/hub.nix
index 622f4b6dac05..dc0412f7de2f 100644
--- a/nixos/tests/git/hub.nix
+++ b/nixos/tests/git/hub.nix
@@ -1,9 +1,6 @@
 { pkgs, ... }:
 {
   name = "hub";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ nequissimus ];
-  };
 
   nodes.hub =
     { pkgs, ... }:
diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
index 6ff5c604e78f..dd35560c0c8f 100644
--- a/nixos/tests/kafka/base.nix
+++ b/nixos/tests/kafka/base.nix
@@ -11,9 +11,6 @@ let
     }:
     (import ../make-test-python.nix {
       inherit name;
-      meta = with pkgs.lib.maintainers; {
-        maintainers = [ nequissimus ];
-      };
 
       nodes = {
         kafka =
diff --git a/nixos/tests/kernel-generic/default.nix b/nixos/tests/kernel-generic/default.nix
index 60337d82bb70..fe0907d6d32c 100644
--- a/nixos/tests/kernel-generic/default.nix
+++ b/nixos/tests/kernel-generic/default.nix
@@ -46,7 +46,6 @@ let
         name = "kernel-${linuxPackages.kernel.version}";
         meta = with pkgs.lib.maintainers; {
           maintainers = [
-            nequissimus
             atemu
             ma27
           ];
diff --git a/nixos/tests/minecraft-server.nix b/nixos/tests/minecraft-server.nix
index f84a79949e63..a81fdf4faf33 100644
--- a/nixos/tests/minecraft-server.nix
+++ b/nixos/tests/minecraft-server.nix
@@ -6,7 +6,6 @@ in
 { lib, pkgs, ... }:
 {
   name = "minecraft-server";
-  meta.maintainers = with lib.maintainers; [ nequissimus ];
 
   node.pkgsReadOnly = false;
 
diff --git a/nixos/tests/shadow.nix b/nixos/tests/shadow.nix
index 585abc599a97..04ee0a2bf95d 100644
--- a/nixos/tests/shadow.nix
+++ b/nixos/tests/shadow.nix
@@ -10,9 +10,6 @@ in
 { pkgs, ... }:
 {
   name = "shadow";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ nequissimus ];
-  };
 
   nodes.shadow =
     { pkgs, ... }:
diff --git a/nixos/tests/xmonad.nix b/nixos/tests/xmonad.nix
index 2bc171917cc4..735c200679a2 100644
--- a/nixos/tests/xmonad.nix
+++ b/nixos/tests/xmonad.nix
@@ -57,7 +57,6 @@ in
   name = "xmonad";
   meta = with pkgs.lib.maintainers; {
     maintainers = [
-      nequissimus
       ivanbrennan
     ];
   };
diff --git a/nixos/tests/xterm.nix b/nixos/tests/xterm.nix
index caf1780d1565..753f37022322 100644
--- a/nixos/tests/xterm.nix
+++ b/nixos/tests/xterm.nix
@@ -1,9 +1,6 @@
 { pkgs, ... }:
 {
   name = "xterm";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ nequissimus ];
-  };
 
   nodes.machine = {
     imports = [ ./common/x11.nix ];
diff --git a/nixos/tests/zookeeper.nix b/nixos/tests/zookeeper.nix
index b1fc0d3a8604..311406741e85 100644
--- a/nixos/tests/zookeeper.nix
+++ b/nixos/tests/zookeeper.nix
@@ -8,7 +8,6 @@ in
   name = "zookeeper";
   meta = with pkgs.lib.maintainers; {
     maintainers = [
-      nequissimus
       ztzg
     ];
   };
diff --git a/pkgs/by-name/co/coursier/package.nix b/pkgs/by-name/co/coursier/package.nix
index 51ce6aa5c88f..056a92738475 100644
--- a/pkgs/by-name/co/coursier/package.nix
+++ b/pkgs/by-name/co/coursier/package.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       adelbertc
-      nequissimus
     ];
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/fa/fastJson/package.nix b/pkgs/by-name/fa/fastJson/package.nix
index 5090cfcb9fc4..0544ab10093a 100644
--- a/pkgs/by-name/fa/fastJson/package.nix
+++ b/pkgs/by-name/fa/fastJson/package.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
     description = "Fast json library for C";
     homepage = "https://github.com/rsyslog/libfastjson";
     license = licenses.mit;
-    maintainers = with maintainers; [ nequissimus ];
     platforms = with platforms; unix;
   };
 }
diff --git a/pkgs/by-name/gi/gitmoji-cli/package.nix b/pkgs/by-name/gi/gitmoji-cli/package.nix
index f72cabe64756..11456c11f171 100644
--- a/pkgs/by-name/gi/gitmoji-cli/package.nix
+++ b/pkgs/by-name/gi/gitmoji-cli/package.nix
@@ -48,7 +48,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "gitmoji";
     maintainers = with lib.maintainers; [
-      nequissimus
       yzx9
     ];
   };
diff --git a/pkgs/by-name/ht/httpstat/package.nix b/pkgs/by-name/ht/httpstat/package.nix
index 826e2b874db8..e82c1a9182b5 100644
--- a/pkgs/by-name/ht/httpstat/package.nix
+++ b/pkgs/by-name/ht/httpstat/package.nix
@@ -30,6 +30,5 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "httpstat";
     homepage = "https://github.com/reorx/httpstat";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nequissimus ];
   };
 }
diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index b1f8cf84df31..5cd87aebdb10 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -81,7 +81,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = licenses.mit;
     maintainers = with maintainers; [
       earldouglas
-      nequissimus
     ];
     changelog = "https://www.jenkins.io/changelog-stable/#v${finalAttrs.version}";
     mainProgram = "jenkins-cli";
diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
index ea275871df81..32fca0879baa 100644
--- a/pkgs/by-name/na/nano/package.nix
+++ b/pkgs/by-name/na/nano/package.nix
@@ -105,7 +105,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       joachifm
-      nequissimus
       sigmasquadron
     ];
     platforms = platforms.all;
diff --git a/pkgs/by-name/na/nanorc/package.nix b/pkgs/by-name/na/nanorc/package.nix
index ed3d734f5865..f233503e1e0f 100644
--- a/pkgs/by-name/na/nanorc/package.nix
+++ b/pkgs/by-name/na/nanorc/package.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation rec {
     description = "Improved Nano Syntax Highlighting Files";
     homepage = "https://github.com/scopatz/nanorc";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ nequissimus ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/oh/oh-my-zsh/package.nix b/pkgs/by-name/oh/oh-my-zsh/package.nix
index 11618f1ef33c..6edd3fb4d9b0 100644
--- a/pkgs/by-name/oh/oh-my-zsh/package.nix
+++ b/pkgs/by-name/oh/oh-my-zsh/package.nix
@@ -130,6 +130,5 @@ stdenv.mkDerivation rec {
     homepage = "https://ohmyz.sh/";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ nequissimus ];
   };
 }
diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
index da3957eada9d..8d5200bbd9a4 100644
--- a/pkgs/by-name/sb/sbt-extras/package.nix
+++ b/pkgs/by-name/sb/sbt-extras/package.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/paulp/sbt-extras";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      nequissimus
       puffnfresh
     ];
     mainProgram = "sbt";
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index a53997d95010..97f2f708c6bd 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -113,7 +113,6 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://invisible-island.net/xterm";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ nequissimus ];
     platforms = with lib.platforms; linux ++ darwin;
     changelog = "https://invisible-island.net/xterm/xterm.log.html";
     mainProgram = "xterm";
diff --git a/pkgs/development/compilers/scala/2.x.nix b/pkgs/development/compilers/scala/2.x.nix
index d8dde89e919f..921a946597db 100644
--- a/pkgs/development/compilers/scala/2.x.nix
+++ b/pkgs/development/compilers/scala/2.x.nix
@@ -113,7 +113,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     branch = versions.majorMinor version;
     maintainers = with maintainers; [
-      nequissimus
       kashw2
     ];
   };
diff --git a/pkgs/development/python-modules/protobuf3-to-dict/default.nix b/pkgs/development/python-modules/protobuf3-to-dict/default.nix
index e613c1d23eb2..91fec62cc63b 100644
--- a/pkgs/development/python-modules/protobuf3-to-dict/default.nix
+++ b/pkgs/development/python-modules/protobuf3-to-dict/default.nix
@@ -29,6 +29,5 @@ buildPythonPackage rec {
     description = "Teeny Python library for creating Python dicts from protocol buffers and the reverse";
     homepage = "https://github.com/kaporzhu/protobuf-to-dict";
     license = licenses.publicDomain;
-    maintainers = with maintainers; [ nequissimus ];
   };
 }
diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
index 6776c46246d9..74f942db1a2f 100644
--- a/pkgs/development/python-modules/sagemaker/default.nix
+++ b/pkgs/development/python-modules/sagemaker/default.nix
@@ -118,6 +118,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/aws/sagemaker-python-sdk/";
     changelog = "https://github.com/aws/sagemaker-python-sdk/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nequissimus ];
   };
 }
diff --git a/pkgs/development/python-modules/smdebug-rulesconfig/default.nix b/pkgs/development/python-modules/smdebug-rulesconfig/default.nix
index 6f91ebe4c79a..2500122c8ffb 100644
--- a/pkgs/development/python-modules/smdebug-rulesconfig/default.nix
+++ b/pkgs/development/python-modules/smdebug-rulesconfig/default.nix
@@ -23,6 +23,5 @@ buildPythonPackage rec {
     description = "These builtin rules are available in Amazon SageMaker";
     homepage = "https://github.com/awslabs/sagemaker-debugger-rulesconfig";
     license = licenses.asl20;
-    maintainers = with maintainers; [ nequissimus ];
   };
 }
diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 40a390ff5168..7fc9012751b6 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -82,7 +82,6 @@ let
         '';
         homepage = "https://github.com/com-lihaoyi/Ammonite";
         license = licenses.mit;
-        maintainers = [ maintainers.nequissimus ];
         mainProgram = "amm";
         platforms = platforms.all;
       };
diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
index c6f0d8c5f7e8..f042d41f8764 100644
--- a/pkgs/development/tools/build-managers/sbt/default.nix
+++ b/pkgs/development/tools/build-managers/sbt/default.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     description = "Build tool for Scala, Java and more";
     maintainers = with maintainers; [
-      nequissimus
       kashw2
     ];
     platforms = platforms.unix;
