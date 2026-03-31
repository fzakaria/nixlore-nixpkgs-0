From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb-mcp-server: init at 0.2.0
Date: Tue, 31 Mar 2026 09:49:19 +0000
Message-ID: <505250.patch.5701f64cea6f@nixpkgs.nixlore.dev>
In-Reply-To: <505250@nixpkgs.nixlore.dev>
References: <505250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505250/commits/5701f64cea6f1b37fef682302c474c69dd73d84f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/influxdb-mcp-server/package.nix        | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/in/influxdb-mcp-server/package.nix

diff --git a/pkgs/by-name/in/influxdb-mcp-server/package.nix b/pkgs/by-name/in/influxdb-mcp-server/package.nix
new file mode 100644
index 000000000000..de20451f0e11
--- /dev/null
+++ b/pkgs/by-name/in/influxdb-mcp-server/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "influxdb-mcp-server";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "idoru";
+    repo = "influxdb-mcp-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9JDEAKCgEyhnWxYLomnYU/mazBnDsbb2va9x+cIsgOQ=";
+  };
+
+  npmDepsHash = "sha256-83jchkTARy4DxuQmBd5VorWrrQrQccq9lIggAQSk2yE=";
+
+  dontNpmBuild = true;
+
+  meta = {
+    description = "An MCP Server for querying InfluxDB";
+    homepage = "https://github.com/idoru/influxdb-mcp-server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "influxdb-mcp-server";
+    platforms = lib.platforms.all;
+  };
+})
