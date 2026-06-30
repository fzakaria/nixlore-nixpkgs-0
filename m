From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cohttp-server-lwt-unix: init at 6.2.1
Date: Tue, 30 Jun 2026 12:44:06 +0000
Message-ID: <537044.patch.488d294af1e1@nixpkgs.nixlore.dev>
In-Reply-To: <537044@nixpkgs.nixlore.dev>
References: <537044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537044/commits/488d294af1e102f953595ab3337ba62cdacd4b98
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cohttp/server-lwt-unix.nix  | 24 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cohttp/server-lwt-unix.nix

diff --git a/pkgs/development/ocaml-modules/cohttp/server-lwt-unix.nix b/pkgs/development/ocaml-modules/cohttp/server-lwt-unix.nix
new file mode 100644
index 000000000000..a600600f416b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cohttp/server-lwt-unix.nix
@@ -0,0 +1,24 @@
+{
+  buildDunePackage,
+  cohttp,
+  cohttp-lwt-unix,
+  http,
+  lwt,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "cohttp-server-lwt-unix";
+  inherit (cohttp) version src;
+
+  propagatedBuildInputs = [
+    http
+    lwt
+  ];
+
+  checkInputs = [ cohttp-lwt-unix ];
+  doCheck = true;
+
+  meta = cohttp.meta // {
+    description = "Lightweight Cohttp + Lwt based HTTP server";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 314a1286728d..6858539d4229 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -288,6 +288,8 @@ let
 
         cohttp-lwt-unix = callPackage ../development/ocaml-modules/cohttp/lwt-unix.nix { };
 
+        cohttp-server-lwt-unix = callPackage ../development/ocaml-modules/cohttp/server-lwt-unix.nix { };
+
         cohttp-top = callPackage ../development/ocaml-modules/cohttp/top.nix { };
 
         coin = callPackage ../development/ocaml-modules/coin { };
