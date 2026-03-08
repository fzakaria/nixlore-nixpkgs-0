From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.opentelemetry-instrumentation-requests: fix test fixtures
Date: Sun, 08 Mar 2026 22:19:25 +0000
Message-ID: <498050.patch.a84547aa7489@nixpkgs.nixlore.dev>
In-Reply-To: <498050@nixpkgs.nixlore.dev>
References: <498050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498050/commits/a84547aa748905969c54c0b5a5a154f552d1eb09
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                                       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
index e64aa913d50b..5adf35cc516f 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  fetchpatch,
   requests,
   hatchling,
   opentelemetry-api,
@@ -18,6 +19,16 @@ buildPythonPackage {
 
   sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-requests";
 
+  patches = [
+    # remove hardcoded requests version from fixtures
+    (fetchpatch {
+      url = "https://github.com/open-telemetry/opentelemetry-python-contrib/commit/69a94e0c3b25edfdc4abeb18a4d26f5b7532e7ba.patch";
+      stripLen = 2;
+      includes = [ "tests/test_requests_integration.py" ];
+      hash = "sha256-JGWJVHR6lAg8bG1fpfJ4BJbqipnVFRLV7i/bKwOmtPk=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   dependencies = [
