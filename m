From: "Michael Lundquist" <michaellundquist7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluence-cli: init at 2.1.8
Date: Thu, 30 Apr 2026 11:48:51 +0000
Message-ID: <515039.patch.be2252696629@nixpkgs.nixlore.dev>
In-Reply-To: <515039@nixpkgs.nixlore.dev>
References: <515039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515039/commits/be225269662944d0fa7b4ddb643df0def5132287
X-GitHub-Login: user-name-is-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confluence-cli/package.nix | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/co/confluence-cli/package.nix

diff --git a/pkgs/by-name/co/confluence-cli/package.nix b/pkgs/by-name/co/confluence-cli/package.nix
new file mode 100644
index 000000000000..58f2b027bb2c
--- /dev/null
+++ b/pkgs/by-name/co/confluence-cli/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "confluence-cli";
+  version = "2.1.8";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pchuri";
+    repo = "confluence-cli";
+    rev = "v${version}";
+    hash = "sha256-iTC1kenUQXYLnZ1KxhMaXeEJF2tih8HjlOsxq1Xtjds=";
+  };
+
+  npmDepsHash = "sha256-T06O6M2hjp9v32FKgVATQ42nhHVEN5+Rv2GcXkdp7zI=";
+
+  dontNpmBuild = true;
+
+  meta = {
+    description = "Command-line interface for Atlassian Confluence";
+    homepage = "https://github.com/pchuri/confluence-cli";
+    license = lib.licenses.mit;
+    mainProgram = "confluence";
+    maintainers = [ ];
+  };
+}
