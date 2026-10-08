From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.git-mirage: fix build with awa 0.7.0
Date: Thu, 08 Oct 2026 08:57:38 +0000
Message-ID: <571656.patch.08657ae39485@nixpkgs.nixlore.dev>
In-Reply-To: <571656@nixpkgs.nixlore.dev>
References: <571656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571656/commits/08657ae394852caf8b66372a76e00f0b014d3be6
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/git/mirage-awa-0.7.0.patch  | 42 +++++++++++++++++++
 pkgs/development/ocaml-modules/git/mirage.nix |  3 +-
 2 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ocaml-modules/git/mirage-awa-0.7.0.patch

diff --git a/pkgs/development/ocaml-modules/git/mirage-awa-0.7.0.patch b/pkgs/development/ocaml-modules/git/mirage-awa-0.7.0.patch
new file mode 100644
index 000000000000..58df46e5388f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/git/mirage-awa-0.7.0.patch
@@ -0,0 +1,42 @@
+--- a/src/git-mirage/git_mirage_ssh.ml
++++ b/src/git-mirage/git_mirage_ssh.ml
+@@ -3,7 +3,7 @@
+ type endpoint = {
+   port : int;
+   hostname : string;
+-  authenticator : Awa.Keys.authenticator option;
++  authenticator : Awa.Keys.authenticator;
+   user : string;
+   credentials : [ `Password of string | `Pubkey of Awa.Hostkey.priv ];
+   path : string;
+@@ -67,8 +67,8 @@
+       >>= function
+       | Error (`Msg err) -> Lwt.return_error (`Connect (`Msg err))
+       | Ok ((_ipaddr, _port), flow) -> (
+-          client_of_flow ?authenticator:edn.authenticator ~user:edn.user
+-            edn.credentials channel_request flow
++          client_of_flow edn.authenticator ~user:edn.user edn.credentials
++            channel_request flow
+           >>= function
+           | Error err -> Lwt.return_error (`Connect err)
+           | Ok _ as v -> Lwt.return v)
+@@ -130,7 +130,7 @@
+             req Smart_git.git_capabilities;
+             opt git_mirage_ssh_key;
+             opt git_mirage_ssh_password;
+-            opt git_mirage_ssh_authenticator;
++            req git_mirage_ssh_authenticator;
+           ]
+         ~k:k1 ctx
+     in
+--- a/src/git-mirage/git_mirage_ssh.mli
++++ b/src/git-mirage/git_mirage_ssh.mli
+@@ -1,7 +1,7 @@
+ type endpoint = {
+   port : int;
+   hostname : string;
+-  authenticator : Awa.Keys.authenticator option;
++  authenticator : Awa.Keys.authenticator;
+   user : string;
+   credentials : [ `Password of string | `Pubkey of Awa.Hostkey.priv ];
+   path : string;
diff --git a/pkgs/development/ocaml-modules/git/mirage.nix b/pkgs/development/ocaml-modules/git/mirage.nix
index cc897e69542f..9d8872bd34a6 100644
--- a/pkgs/development/ocaml-modules/git/mirage.nix
+++ b/pkgs/development/ocaml-modules/git/mirage.nix
@@ -37,7 +37,8 @@ buildDunePackage {
 
   inherit (git) version src;
 
-  minimalOCamlVersion = "4.08";
+  # host key authenticator is mandatory in awa 0.7.0
+  patches = [ ./mirage-awa-0.7.0.patch ];
 
   buildInputs = [
     happy-eyeballs-mirage
