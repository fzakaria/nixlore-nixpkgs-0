From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cohttp-server-lwt-unix: init at 6.2.1
Date: Tue, 30 Jun 2026 13:02:29 +0000
Message-ID: <537056.patch.738de9c8cc1d@nixpkgs.nixlore.dev>
In-Reply-To: <537056@nixpkgs.nixlore.dev>
References: <537056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537056/commits/738de9c8cc1dcb958204abbec59ae2c3c922950d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 488d294af1e102f953595ab3337ba62cdacd4b98)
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
index 994d4ac6a898..9789f6328561 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -284,6 +284,8 @@ let
 
         cohttp-lwt-unix = callPackage ../development/ocaml-modules/cohttp/lwt-unix.nix { };
 
+        cohttp-server-lwt-unix = callPackage ../development/ocaml-modules/cohttp/server-lwt-unix.nix { };
+
         cohttp-top = callPackage ../development/ocaml-modules/cohttp/top.nix { };
 
         coin = callPackage ../development/ocaml-modules/coin { };
