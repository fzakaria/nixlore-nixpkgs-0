From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dns-client-miou-unix: init at 10.2.3
Date: Tue, 20 Jan 2026 14:40:05 +0000
Message-ID: <481967.patch.27ee049a158a@nixpkgs.nixlore.dev>
In-Reply-To: <481967@nixpkgs.nixlore.dev>
References: <481967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481967/commits/27ee049a158a2682ba5b57a433b3f2411de25664
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/dns/client-miou-unix.nix    | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/dns/client-miou-unix.nix

diff --git a/pkgs/development/ocaml-modules/dns/client-miou-unix.nix b/pkgs/development/ocaml-modules/dns/client-miou-unix.nix
new file mode 100644
index 000000000000..a9aec24a6469
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dns/client-miou-unix.nix
@@ -0,0 +1,32 @@
+{
+  buildDunePackage,
+  dns,
+  dns-client,
+  domain-name,
+  ipaddr,
+  miou,
+  tls-miou-unix,
+  happy-eyeballs,
+  happy-eyeballs-miou-unix,
+}:
+
+buildDunePackage {
+  pname = "dns-client-miou-unix";
+  inherit (dns) src version;
+
+  propagatedBuildInputs = [
+    dns-client
+    domain-name
+    ipaddr
+    miou
+    tls-miou-unix
+    happy-eyeballs
+    happy-eyeballs-miou-unix
+  ];
+
+  doCheck = true;
+
+  meta = dns-client.meta // {
+    description = "DNS client API for Miou";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index fae503738479..7d636a8f1652 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -413,6 +413,8 @@ let
 
         dns-client-lwt = callPackage ../development/ocaml-modules/dns/client-lwt.nix { };
 
+        dns-client-miou-unix = callPackage ../development/ocaml-modules/dns/client-miou-unix.nix { };
+
         dns-client-mirage = callPackage ../development/ocaml-modules/dns/client-mirage.nix { };
 
         dns-mirage = callPackage ../development/ocaml-modules/dns/mirage.nix { };
