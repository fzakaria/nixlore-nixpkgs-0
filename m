From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] protoc-gen-connect-go_1: init at 1.21.0
Date: Fri, 09 Oct 2026 08:58:54 +0000
Message-ID: <572060.patch.88abf8418728@nixpkgs.nixlore.dev>
In-Reply-To: <572060@nixpkgs.nixlore.dev>
References: <572060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572060/commits/88abf841872812cbafa6540f22a6aa9244ec4877
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protoc-gen-connect-go_1/package.nix    | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-connect-go_1/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-connect-go_1/package.nix b/pkgs/by-name/pr/protoc-gen-connect-go_1/package.nix
new file mode 100644
index 000000000000..7ccef54f7e55
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-connect-go_1/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "protoc-gen-connect-go";
+  version = "1.21.0";
+
+  __structuredAttrs = true;
+
+  # required for tests
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "connectrpc";
+    repo = "connect-go";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vTwRdX9iJrk4PUlQjuO/geg/T4Z2uDrvsH7lMySdDgc=";
+  };
+
+  vendorHash = "sha256-0XmH9V7Bbuzj//87Ev6KRy6ijsgh7K6JRhhM5WY7K38=";
+
+  subPackages = [
+    "cmd/protoc-gen-connect-go"
+  ];
+
+  preCheck = ''
+    # test all paths
+    unset subPackages
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        # other tests work, could be related to sandboxing or timings
+        # got:  unavailable
+        # want: deadline_exceeded
+        # client_ext_test.go:789: actual receive error from /connect.ping.v1.PingService/Sum: unavailable: io: read/write on closed pipe
+        "TestClientDeadlineHandling/read-write"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    description = "Simple, reliable, interoperable, better gRPC";
+    mainProgram = "protoc-gen-connect-go";
+    homepage = "https://github.com/connectrpc/connect-go";
+    changelog = "https://github.com/connectrpc/connect-go/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      kilimnik
+      jk
+    ];
+  };
+})
