From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.capnp-rpc-net: init at 2.1.2-unstable-2026-09-13
Date: Tue, 22 Sep 2026 13:04:54 +0000
Message-ID: <565838.patch.dd6cdf39477e@nixpkgs.nixlore.dev>
In-Reply-To: <565838@nixpkgs.nixlore.dev>
References: <565838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565838/commits/dd6cdf39477ed517698af51ca6316cfb67c972e8
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: StepBroBD <ysun@duck.com>
---
 .../ocaml-modules/capnp-rpc/net.nix           | 53 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/capnp-rpc/net.nix

diff --git a/pkgs/development/ocaml-modules/capnp-rpc/net.nix b/pkgs/development/ocaml-modules/capnp-rpc/net.nix
new file mode 100644
index 000000000000..5e799c439ac5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/capnp-rpc/net.nix
@@ -0,0 +1,53 @@
+{
+  buildDunePackage,
+  asn1-combinators,
+  astring,
+  base64,
+  capnp,
+  capnp-rpc,
+  capnproto,
+  cstruct,
+  fmt,
+  logs,
+  mirage-crypto,
+  mirage-crypto-rng,
+  prometheus,
+  ptime,
+  tls-eio,
+  uri,
+  x509,
+}:
+
+buildDunePackage {
+  pname = "capnp-rpc-net";
+
+  minimalOCamlVersion = "5.2";
+
+  inherit (capnp-rpc) src version;
+
+  nativeBuildInputs = [
+    capnproto
+  ];
+
+  propagatedBuildInputs = [
+    asn1-combinators
+    astring
+    base64
+    capnp
+    capnp-rpc
+    cstruct
+    fmt
+    logs
+    mirage-crypto
+    mirage-crypto-rng
+    prometheus
+    ptime
+    tls-eio
+    uri
+    x509
+  ];
+
+  meta = capnp-rpc.meta // {
+    description = "Network and TLS support for Cap'n Proto RPC services";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 20e3a8008bc6..c5c7d106d0e9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -219,6 +219,8 @@ let
 
         capnp-rpc = callPackage ../development/ocaml-modules/capnp-rpc { };
 
+        capnp-rpc-net = callPackage ../development/ocaml-modules/capnp-rpc/net.nix { };
+
         caqti = callPackage ../development/ocaml-modules/caqti { };
 
         caqti-async = callPackage ../development/ocaml-modules/caqti/async.nix { };
