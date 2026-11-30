From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: add web UI regression test
Date: Mon, 30 Nov 2026 15:33:20 +0000
Message-ID: <595619.patch.cf60a88c3a5b@nixpkgs.nixlore.dev>
In-Reply-To: <595619@nixpkgs.nixlore.dev>
References: <595619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595619/commits/cf60a88c3a5becc38e659ea16278f8369b157466
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
(cherry picked from commit 692f98b0723104a1181516be5e5d19e48482f8fd)
---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/llama-cpp.nix             | 18 ++++++++++++++++++
 pkgs/by-name/ll/llama-cpp/package.nix |  2 ++
 3 files changed, 21 insertions(+)
 create mode 100644 nixos/tests/llama-cpp.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a2ad4a214c24..0d1929e25c92 100644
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
index 8bbaebdeaa4d..906675bff451 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -51,6 +51,7 @@
   vulkan-loader,
   spirv-headers,
   ninja,
+  nixosTests,
 }:
 
 let
@@ -269,6 +270,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.updateScript = ./update.sh;
+  passthru.tests.nixos = nixosTests.llama-cpp;
 
   meta = {
     description =
