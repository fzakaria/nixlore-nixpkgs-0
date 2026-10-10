From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] wasmtime_48: init at 48.0.6
Date: Sat, 10 Oct 2026 23:57:22 +0000
Message-ID: <572638.patch.c0e450be44c7@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638/commits/c0e450be44c7fec17869283da1958172095aa18f
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix    |  5 +++++
 pkgs/by-name/wa/wasmtime_48/package.nix | 16 ++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasmtime_48/package.nix

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 02bfe0b459e8..e93eaaf937e9 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -21,6 +21,11 @@ let
       hash = "sha256-+zwOVdidbJs8IWL1vwghkwvWwaYOQ5LvVlY2BGs0Lbg=";
       cargoHash = "sha256-V64KmH4M/biKmMZh/kT8nd4v8xOlHjOoWEO9RCWyX1c=";
     };
+    lts-48 = {
+      version = "48.0.6";
+      hash = "sha256-UysbVNsE9OVYF3e2+JVIedrKEn34NprLL1S8IUuWgF8=";
+      cargoHash = "sha256-W40zAZKKKEIOZaSDq8jgv2dz3LVHS0+2l2Hwt/zsMo0=";
+    };
     main = {
       version = "49.0.2";
       hash = "sha256-XwJOxAswT93KPPe1/Vv2DHHeNRUhfq68x2giRDQmK9o=";
diff --git a/pkgs/by-name/wa/wasmtime_48/package.nix b/pkgs/by-name/wa/wasmtime_48/package.nix
new file mode 100644
index 000000000000..c5afe3f1eb03
--- /dev/null
+++ b/pkgs/by-name/wa/wasmtime_48/package.nix
@@ -0,0 +1,16 @@
+{
+  nix-update-script,
+  wasmtime,
+}:
+
+# NOTE: LTS Version EOL August 20 2028
+(wasmtime.override { variant = "lts-48"; }).overrideAttrs (old: {
+  passthru = old.passthru // {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v(48\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+})
