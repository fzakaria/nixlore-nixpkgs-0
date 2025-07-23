From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.logs-syslog: init at 0.5.0
Date: Wed, 23 Jul 2025 10:09:22 +0000
Message-ID: <427704.patch.7d94188b08ef@nixpkgs.nixlore.dev>
In-Reply-To: <427704@nixpkgs.nixlore.dev>
References: <427704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427704/commits/7d94188b08efa097f7999ed999be9781e94dd642
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/logs-syslog/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/logs-syslog/default.nix

diff --git a/pkgs/development/ocaml-modules/logs-syslog/default.nix b/pkgs/development/ocaml-modules/logs-syslog/default.nix
new file mode 100644
index 000000000000..95f8134d2cda
--- /dev/null
+++ b/pkgs/development/ocaml-modules/logs-syslog/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  logs,
+  syslog-message,
+  ptime,
+  version ? "0.5.0",
+}:
+
+buildDunePackage {
+  pname = "logs-syslog";
+  inherit version;
+  src = fetchurl {
+    url = "https://github.com/hannesm/logs-syslog/releases/download/v${version}/logs-syslog-${version}.tbz";
+    hash = "sha256-rx7mksA8y1BCEisNTQwSsJaet42eR7tZ3gYzvCqrYNQ=";
+  };
+
+  propagatedBuildInputs = [
+    logs
+    syslog-message
+    ptime
+  ];
+
+  meta = {
+    description = "Logs reporter to syslog (UDP/TCP/TLS)";
+    homepage = "https://github.com/hannesm/logs-syslog";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 03dec5e469ed..34f5d0b6b2ca 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1070,6 +1070,8 @@ let
 
         logs = callPackage ../development/ocaml-modules/logs { };
 
+        logs-syslog = callPackage ../development/ocaml-modules/logs-syslog { };
+
         lru = callPackage ../development/ocaml-modules/lru { };
 
         lsp = callPackage ../development/ocaml-modules/ocaml-lsp/lsp.nix { };
