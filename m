From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.cachet-lwt: init at 0.0.2
Date: Fri, 03 Oct 2025 10:15:34 +0000
Message-ID: <448192.patch.3bfb5c71ebb3@nixpkgs.nixlore.dev>
In-Reply-To: <448192@nixpkgs.nixlore.dev>
References: <448192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448192/commits/3bfb5c71ebb3aed5b5656137c69afb4a778814a4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cachet/lwt.nix | 21 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cachet/lwt.nix

diff --git a/pkgs/development/ocaml-modules/cachet/lwt.nix b/pkgs/development/ocaml-modules/cachet/lwt.nix
new file mode 100644
index 000000000000..6f365e5ac09d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cachet/lwt.nix
@@ -0,0 +1,21 @@
+{
+  buildDunePackage,
+  cachet,
+  lwt,
+  alcotest,
+}:
+
+buildDunePackage {
+  pname = "cachet-lwt";
+  inherit (cachet) src version;
+  propagatedBuildInputs = [
+    cachet
+    lwt
+  ];
+  doCheck = true;
+  checkInputs = [ alcotest ];
+
+  meta = cachet.meta // {
+    description = "A simple cache system for mmap and lwt";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 41802f6ac19d..0a1d544a9d95 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -163,6 +163,8 @@ let
 
         cachet = callPackage ../development/ocaml-modules/cachet { };
 
+        cachet-lwt = callPackage ../development/ocaml-modules/cachet/lwt.nix { };
+
         cairo2 = callPackage ../development/ocaml-modules/cairo2 { };
 
         calendar = callPackage ../development/ocaml-modules/calendar { };
