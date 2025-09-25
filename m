From: "akotro" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tsidp: init at 0.0.4
Date: Thu, 25 Sep 2025 13:18:09 +0000
Message-ID: <446033.patch.f655c05f894f@nixpkgs.nixlore.dev>
In-Reply-To: <446033@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033/commits/f655c05f894f7766f230ce46c2cb67b899865ac8
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsidp/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ts/tsidp/package.nix

diff --git a/pkgs/by-name/ts/tsidp/package.nix b/pkgs/by-name/ts/tsidp/package.nix
new file mode 100644
index 000000000000..8162f533ec07
--- /dev/null
+++ b/pkgs/by-name/ts/tsidp/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "tsidp";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "tailscale";
+    repo = "tsidp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u6dQORtB4eNEFLlouuFV5oxedSN1fZ31YkZavfU1F0U=";
+  };
+
+  vendorHash = "sha256-obtcJTg7V4ij3fGVmZMD7QQwKJX6K5PPslpM1XKCk9Q=";
+
+  meta = {
+    homepage = "https://github.com/tailscale/tsidp";
+    changelog = "https://github.com/tailscale/tsidp/releases/tag/v${finalAttrs.version}";
+    description = "Simple OIDC / OAuth Identity Provider (IdP) server for your tailnet";
+    license = lib.licenses.bsd3;
+    mainProgram = "tsidp";
+    maintainers = with lib.maintainers; [ akotro ];
+  };
+})
