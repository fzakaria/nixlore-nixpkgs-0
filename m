From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.git:_3.18.0_=E2=86=92_3.19.0?=
Date: Mon, 09 Nov 2026 21:36:15 +0000
Message-ID: <585710.patch.1124569a3157@nixpkgs.nixlore.dev>
In-Reply-To: <585710@nixpkgs.nixlore.dev>
References: <585710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585710/commits/1124569a31574649d4579dfc50754a2e3240e018
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/git/default.nix |  6 +--
 .../ocaml-modules/git/mirage-awa-0.7.0.patch  | 42 -------------------
 pkgs/development/ocaml-modules/git/mirage.nix |  3 --
 pkgs/development/ocaml-modules/git/paf.nix    |  7 ----
 pkgs/development/ocaml-modules/git/unix.nix   |  2 -
 5 files changed, 2 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/git/mirage-awa-0.7.0.patch

diff --git a/pkgs/development/ocaml-modules/git/default.nix b/pkgs/development/ocaml-modules/git/default.nix
index d6119aedfb76..6dabe83212df 100644
--- a/pkgs/development/ocaml-modules/git/default.nix
+++ b/pkgs/development/ocaml-modules/git/default.nix
@@ -39,13 +39,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "git";
-  version = "3.18.0";
-
-  minimalOCamlVersion = "4.08";
+  version = "3.19.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-git/releases/download/${finalAttrs.version}/git-${finalAttrs.version}.tbz";
-    hash = "sha256-kleVYn5tquC0vRaqUGh53xHLIB5l/v446BN48Y1RfUs=";
+    hash = "sha256-InOF9DGjnNoiCUYVrkydg0vJHVHMLYLhc52zB/mYfG0=";
   };
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/git/mirage-awa-0.7.0.patch b/pkgs/development/ocaml-modules/git/mirage-awa-0.7.0.patch
deleted file mode 100644
index 58df46e5388f..000000000000
--- a/pkgs/development/ocaml-modules/git/mirage-awa-0.7.0.patch
+++ /dev/null
@@ -1,42 +0,0 @@
---- a/src/git-mirage/git_mirage_ssh.ml
-+++ b/src/git-mirage/git_mirage_ssh.ml
-@@ -3,7 +3,7 @@
- type endpoint = {
-   port : int;
-   hostname : string;
--  authenticator : Awa.Keys.authenticator option;
-+  authenticator : Awa.Keys.authenticator;
-   user : string;
-   credentials : [ `Password of string | `Pubkey of Awa.Hostkey.priv ];
-   path : string;
-@@ -67,8 +67,8 @@
-       >>= function
-       | Error (`Msg err) -> Lwt.return_error (`Connect (`Msg err))
-       | Ok ((_ipaddr, _port), flow) -> (
--          client_of_flow ?authenticator:edn.authenticator ~user:edn.user
--            edn.credentials channel_request flow
-+          client_of_flow edn.authenticator ~user:edn.user edn.credentials
-+            channel_request flow
-           >>= function
-           | Error err -> Lwt.return_error (`Connect err)
-           | Ok _ as v -> Lwt.return v)
-@@ -130,7 +130,7 @@
-             req Smart_git.git_capabilities;
-             opt git_mirage_ssh_key;
-             opt git_mirage_ssh_password;
--            opt git_mirage_ssh_authenticator;
-+            req git_mirage_ssh_authenticator;
-           ]
-         ~k:k1 ctx
-     in
---- a/src/git-mirage/git_mirage_ssh.mli
-+++ b/src/git-mirage/git_mirage_ssh.mli
-@@ -1,7 +1,7 @@
- type endpoint = {
-   port : int;
-   hostname : string;
--  authenticator : Awa.Keys.authenticator option;
-+  authenticator : Awa.Keys.authenticator;
-   user : string;
-   credentials : [ `Password of string | `Pubkey of Awa.Hostkey.priv ];
-   path : string;
diff --git a/pkgs/development/ocaml-modules/git/mirage.nix b/pkgs/development/ocaml-modules/git/mirage.nix
index 9d8872bd34a6..f52f406fb039 100644
--- a/pkgs/development/ocaml-modules/git/mirage.nix
+++ b/pkgs/development/ocaml-modules/git/mirage.nix
@@ -37,9 +37,6 @@ buildDunePackage {
 
   inherit (git) version src;
 
-  # host key authenticator is mandatory in awa 0.7.0
-  patches = [ ./mirage-awa-0.7.0.patch ];
-
   buildInputs = [
     happy-eyeballs-mirage
     ipaddr
diff --git a/pkgs/development/ocaml-modules/git/paf.nix b/pkgs/development/ocaml-modules/git/paf.nix
index 0867363720ca..6a9be8c881e7 100644
--- a/pkgs/development/ocaml-modules/git/paf.nix
+++ b/pkgs/development/ocaml-modules/git/paf.nix
@@ -23,13 +23,6 @@ buildDunePackage {
 
   inherit (git) version src;
 
-  postPatch = ''
-    substituteInPlace src/git-paf/dune --replace-fail bigstringaf 'bigstringaf bstr'
-    substituteInPlace src/git-paf/git_paf.ml --replace-fail Bigstringaf.t Bstr.t
-  '';
-
-  minimalOCamlVersion = "4.08";
-
   propagatedBuildInputs = [
     git
     mimic
diff --git a/pkgs/development/ocaml-modules/git/unix.nix b/pkgs/development/ocaml-modules/git/unix.nix
index 371018a41fea..edd678aadeae 100644
--- a/pkgs/development/ocaml-modules/git/unix.nix
+++ b/pkgs/development/ocaml-modules/git/unix.nix
@@ -36,8 +36,6 @@ buildDunePackage {
   pname = "git-unix";
   inherit (git) version src;
 
-  minimalOCamlVersion = "4.08";
-
   buildInputs = [
     cmdliner
     tcpip
