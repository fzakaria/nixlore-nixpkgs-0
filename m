From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonemaster: init at 1.6.0
Date: Fri, 17 Jul 2026 11:08:06 +0000
Message-ID: <542912.patch.225f73ba6b85@nixpkgs.nixlore.dev>
In-Reply-To: <542912@nixpkgs.nixlore.dev>
References: <542912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542912/commits/225f73ba6b85294a61a325cbcea240163d5d64b3
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DNS delegation health checker with scoring, cohort analysis, and monitoring.
Five binaries: gonemaster, gonemaster-server, gonemaster-client,
gonemaster-nagios, gonemaster-mcp. Server built without embedded UIs.

Assisted-by: pi 0.80.3 with GLM 5.2
---
 pkgs/by-name/go/gonemaster/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/go/gonemaster/package.nix

diff --git a/pkgs/by-name/go/gonemaster/package.nix b/pkgs/by-name/go/gonemaster/package.nix
new file mode 100644
index 000000000000..dfbca34e3d3a
--- /dev/null
+++ b/pkgs/by-name/go/gonemaster/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gonemaster";
+  version = "1.6.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "pawal";
+    repo = "gonemaster";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ufoyusyQY5jm9zbs75ukehLgOt73Q5w6f2AAa/PqnO0=";
+  };
+
+  vendorHash = "sha256-ASrTpOUURL0bEPrUVsidrj0SMrDamNHvW6M2cjl6brI=";
+
+  __structuredAttrs = true;
+
+  subPackages = [
+    "cmd/gonemaster"
+    "cmd/gonemaster-server"
+    "cmd/gonemaster-client"
+    "cmd/gonemaster-nagios"
+    "cmd/gonemaster-mcp"
+  ];
+
+  # Disable the embedded web UIs in gonemaster-server (requires npm/Node).
+  tags = [ "nogui" ];
+
+  # Tests require network access for live DNS queries.
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    version = "v${finalAttrs.version}";
+  };
+
+  meta = {
+    description = "Go implementation of the Zonemaster DNS test engine";
+    homepage = "https://codeberg.org/pawal/gonemaster";
+    changelog = "https://codeberg.org/pawal/gonemaster/src/tag/v${finalAttrs.version}/Changelog";
+    license = lib.licenses.bsd2;
+    mainProgram = "gonemaster";
+    maintainers = with lib.maintainers; [ tomfitzhenry ];
+  };
+})
