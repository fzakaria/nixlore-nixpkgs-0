From: "Yoshiaki Kawazu" <kawazzz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] authsock-filter: init at 0.1.39
Date: Fri, 09 Jan 2026 12:29:36 +0000
Message-ID: <478393.patch.7002dd56275a@nixpkgs.nixlore.dev>
In-Reply-To: <478393@nixpkgs.nixlore.dev>
References: <478393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478393/commits/7002dd56275ac7613cc4ed22b44df7972ed8bbee
X-GitHub-Login: kawaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authsock-filter/package.nix | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/au/authsock-filter/package.nix

diff --git a/pkgs/by-name/au/authsock-filter/package.nix b/pkgs/by-name/au/authsock-filter/package.nix
new file mode 100644
index 000000000000..6c483bf8dcc3
--- /dev/null
+++ b/pkgs/by-name/au/authsock-filter/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "authsock-filter";
+  version = "0.1.39";
+
+  src = fetchFromGitHub {
+    owner = "kawaz";
+    repo = "authsock-filter";
+    tag = "v${version}";
+    hash = "sha256-jr5i25PZZwDwik7EB5Npxe4e6xS7hk8+hMdhFZ1+lGg=";
+  };
+
+  cargoHash = "sha256-qTEhsUeWF56ttAuUHaRACT1/Ed4TQBO2DW4cyQuIa4U=";
+
+  meta = {
+    description = "SSH agent proxy with filtering and logging";
+    homepage = "https://github.com/kawaz/authsock-filter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kawaz ];
+    mainProgram = "authsock-filter";
+    platforms = lib.platforms.unix;
+  };
+}
