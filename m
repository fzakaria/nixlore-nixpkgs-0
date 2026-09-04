From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] ocamlPackages.charrua-server: init at 3.2.1
Date: Fri, 04 Sep 2026 14:59:02 +0000
Message-ID: <559923.patch.3f32d90c641c@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/3f32d90c641c2e169dbe1ffd857fb435fee9ab9d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/charrua/server.nix          | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/charrua/server.nix

diff --git a/pkgs/development/ocaml-modules/charrua/server.nix b/pkgs/development/ocaml-modules/charrua/server.nix
new file mode 100644
index 000000000000..ba369f9fc09f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/charrua/server.nix
@@ -0,0 +1,35 @@
+{
+  buildDunePackage,
+  alcotest,
+  charrua,
+  cstruct,
+  cstruct-unix,
+  ipaddr,
+  macaddr,
+  menhir,
+}:
+
+buildDunePackage {
+  pname = "charrua-server";
+  inherit (charrua) version src;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ menhir ];
+  propagatedBuildInputs = [
+    charrua
+    cstruct
+    ipaddr
+    macaddr
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+    cstruct-unix
+  ];
+
+  meta = charrua.meta // {
+    description = "DHCP server library";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d5836343cc7c..59c53b065318 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -267,6 +267,8 @@ let
 
         charrua = callPackage ../development/ocaml-modules/charrua { };
 
+        charrua-server = callPackage ../development/ocaml-modules/charrua/server.nix { };
+
         chrome-trace = callPackage ../development/ocaml-modules/chrome-trace { };
 
         cil = callPackage ../development/ocaml-modules/cil { };
