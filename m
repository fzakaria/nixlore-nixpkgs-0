From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] ocamlPackages.raven-fehu: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:13 +0000
Message-ID: <445206.patch.32b81ffa3f02@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/32b81ffa3f028c87d59c45b8f2fd04e141ddc6d1
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/raven/fehu.nix | 34 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/fehu.nix

diff --git a/pkgs/development/ocaml-modules/raven/fehu.nix b/pkgs/development/ocaml-modules/raven/fehu.nix
new file mode 100644
index 000000000000..0decf203ea89
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/fehu.nix
@@ -0,0 +1,34 @@
+{
+  buildDunePackage,
+  alcotest,
+  raven,
+  raven-kaun,
+  raven-rune,
+  yojson,
+}:
+
+buildDunePackage {
+  pname = "fehu";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    raven-kaun
+    raven-rune
+    yojson
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+  ];
+
+  meta = raven.meta // {
+    description = "Reinforcement learning framework for OCaml";
+    longDescription = ''
+      Fehu is a reinforcement learning framework built on Raven's ecosystem,
+      providing environments, algorithms, and training utilities
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 34fc033cbd96..744a22004709 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1817,6 +1817,8 @@ let
 
         raven = callPackage ../development/ocaml-modules/raven { };
 
+        raven-fehu = callPackage ../development/ocaml-modules/raven/fehu.nix { };
+
         raven-hugin = callPackage ../development/ocaml-modules/raven/hugin.nix { };
 
         raven-kaun = callPackage ../development/ocaml-modules/raven/kaun.nix { };
