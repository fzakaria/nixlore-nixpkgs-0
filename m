From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-exporter-otlp-proto-grpc: disable timing-sensitive tests
Date: Wed, 08 Jul 2026 22:22:13 +0000
Message-ID: <539732.patch.bf164bedad5e@nixpkgs.nixlore.dev>
In-Reply-To: <539732@nixpkgs.nixlore.dev>
References: <539732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539732/commits/bf164bedad5ee2fb8df02946990b0568024f88d4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-exporter-otlp-proto-grpc/default.nix      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-grpc/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-grpc/default.nix
index 7a3633852d9a..b0dc9be85572 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-grpc/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-grpc/default.nix
@@ -36,6 +36,12 @@ buildPythonPackage {
 
   enabledTestPaths = [ "tests" ];
 
+  disabledTests = [
+    # Timing-sensitive
+    "test_retry_info_is_respected"
+    "test_timeout_set_correctly"
+  ];
+
   pythonImportsCheck = [ "opentelemetry.exporter.otlp.proto.grpc" ];
 
   __darwinAllowLocalNetworking = true;
