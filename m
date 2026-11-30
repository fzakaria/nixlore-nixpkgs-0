From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: add web UI regression test
Date: Mon, 30 Nov 2026 04:17:12 +0000
Message-ID: <595368.patch.692f98b07231@nixpkgs.nixlore.dev>
In-Reply-To: <595368@nixpkgs.nixlore.dev>
References: <595368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595368/commits/692f98b0723104a1181516be5e5d19e48482f8fd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/llama-cpp.nix             | 18 ++++++++++++++++++
 pkgs/by-name/ll/llama-cpp/package.nix |  2 ++
 3 files changed, 21 insertions(+)
 create mode 100644 nixos/tests/llama-cpp.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1a5790fe9cd5..3277aa515676 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1059,6 +1059,7 @@ in
   livekit = runTest ./networking/livekit.nix;
   lix = runTest ./lix.nix;
   lk-jwt-service = runTest ./matrix/lk-jwt-service.nix;
+  llama-cpp = runTest ./llama-cpp.nix;
   llama-swap = import ./web-servers/llama-swap.nix {
     inherit pkgs runTest;
   };
diff --git a/nixos/tests/llama-cpp.nix b/nixos/tests/llama-cpp.nix
new file mode 100644
index 000000000000..601621a8cee2
--- /dev/null
+++ b/nixos/tests/llama-cpp.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+{
+  name = "llama-cpp";
+  meta.maintainers = with lib.maintainers; [ booxter ];
+
+  nodes.machine = {
+    services.llama-cpp.enable = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("llama-cpp.service")
+    machine.wait_for_open_port(8080)
+
+    with subtest("serve the web UI"):
+        html = machine.succeed("curl --fail --compressed http://localhost:8080/")
+        assert "<!doctype html>" in html.lower()
+  '';
+}
diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index dc05e7e8fa25..fd40625b592c 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -51,6 +51,7 @@
   vulkan-loader,
   spirv-headers,
   ninja,
+  nixosTests,
 }:
 
 let
@@ -272,6 +273,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.updateScript = ./update.sh;
+  passthru.tests.nixos = nixosTests.llama-cpp;
 
   meta = {
     description =
