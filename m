From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.capnp-rpc-unix: init at 2.1.2-unstable-2026-09-13
Date: Tue, 22 Sep 2026 13:04:55 +0000
Message-ID: <565838.patch.0d996e3d247a@nixpkgs.nixlore.dev>
In-Reply-To: <565838@nixpkgs.nixlore.dev>
References: <565838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565838/commits/0d996e3d247a86ce58536618d4d02a505b549068
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: StepBroBD <ysun@duck.com>
---
 .../ocaml-modules/capnp-rpc/unix.nix          | 65 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/capnp-rpc/unix.nix

diff --git a/pkgs/development/ocaml-modules/capnp-rpc/unix.nix b/pkgs/development/ocaml-modules/capnp-rpc/unix.nix
new file mode 100644
index 000000000000..f65db1a13e5a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/capnp-rpc/unix.nix
@@ -0,0 +1,65 @@
+{
+  buildDunePackage,
+  alcotest,
+  astring,
+  base64,
+  capnp,
+  capnp-rpc,
+  capnp-rpc-net,
+  capnproto,
+  cmdliner,
+  cstruct,
+  eio,
+  eio_main,
+  fmt,
+  ipaddr,
+  logs,
+  mdx,
+  mirage-crypto-rng,
+}:
+
+buildDunePackage {
+  pname = "capnp-rpc-unix";
+
+  minimalOCamlVersion = "5.2";
+
+  inherit (capnp-rpc) src version;
+
+  nativeBuildInputs = [
+    capnp
+    capnproto
+  ];
+
+  propagatedBuildInputs = [
+    astring
+    base64
+    capnp-rpc
+    capnp-rpc-net
+    cmdliner
+    cstruct
+    eio
+    fmt
+    ipaddr
+    logs
+    mirage-crypto-rng
+  ];
+
+  checkInputs = [
+    alcotest
+    eio_main
+    (mdx.override { inherit logs; })
+  ];
+
+  nativeCheckInputs = [ mdx.bin ];
+
+  doCheck = true;
+  __darwinAllowLocalNetworking = true;
+
+  preCheck = ''
+    export XDG_CACHE_HOME="$TMPDIR/cache"
+  '';
+
+  meta = capnp-rpc.meta // {
+    description = "Unix helpers for Cap'n Proto RPC services";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index c5c7d106d0e9..f8e7f16a1d61 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -221,6 +221,8 @@ let
 
         capnp-rpc-net = callPackage ../development/ocaml-modules/capnp-rpc/net.nix { };
 
+        capnp-rpc-unix = callPackage ../development/ocaml-modules/capnp-rpc/unix.nix { };
+
         caqti = callPackage ../development/ocaml-modules/caqti { };
 
         caqti-async = callPackage ../development/ocaml-modules/caqti/async.nix { };
