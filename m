From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey-ldap: init at 1.1.0
Date: Sun, 31 May 2026 15:32:08 +0000
Message-ID: <526395.patch.c7a348d6251c@nixpkgs.nixlore.dev>
In-Reply-To: <526395@nixpkgs.nixlore.dev>
References: <526395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526395/commits/c7a348d6251cb10cf74f4116a6acb1bc0511b00f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valkey-ldap/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/va/valkey-ldap/package.nix

diff --git a/pkgs/by-name/va/valkey-ldap/package.nix b/pkgs/by-name/va/valkey-ldap/package.nix
new file mode 100644
index 000000000000..8cb999750cfe
--- /dev/null
+++ b/pkgs/by-name/va/valkey-ldap/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchFromGitHub,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "valkey-ldap";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "valkey-io";
+    repo = "valkey-ldap";
+    tag = finalAttrs.version;
+    hash = "sha256-+D3Mvm4ZRgv3830tpHTt/Hxga2CuAC+5ZaosF1HSpno=";
+  };
+
+  cargoHash = "sha256-HfiMr1un2dKFAdjBTNKRS1fB9Z/iMcJmMkqDyCbDswk=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    openssl
+    rustPlatform.bindgenHook
+  ];
+
+  # Requires custom memory allocator
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/valkey-io/valkey-ldap/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Module which brings LDAP authentication fo Valkey";
+    homepage = "https://github.com/valkey-io/valkey-ldap";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    teams = [ lib.teams.redis ];
+  };
+})
