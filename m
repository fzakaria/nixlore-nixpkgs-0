From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.oidc: init at 0.6.0
Date: Fri, 05 Jun 2026 08:17:59 +0000
Message-ID: <528285.patch.a9a768d23a3b@nixpkgs.nixlore.dev>
In-Reply-To: <528285@nixpkgs.nixlore.dev>
References: <528285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528285/commits/a9a768d23a3b6a70f147bd99c1744f000083ef71
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../http/nginx/modules/oidc/package.nix       | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/servers/http/nginx/modules/oidc/package.nix

diff --git a/pkgs/servers/http/nginx/modules/oidc/package.nix b/pkgs/servers/http/nginx/modules/oidc/package.nix
new file mode 100644
index 000000000000..69f62bcefc81
--- /dev/null
+++ b/pkgs/servers/http/nginx/modules/oidc/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  mkNginxPlugin,
+  hiredis,
+  jansson,
+}:
+mkNginxPlugin (finalAttrs: {
+  pname = "oidc";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "kjdev";
+    repo = "nginx-oidc";
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-/zvE28uVYOKNx7htlg5meiQegvFupbSkhhA6l+5KDHs=";
+  };
+
+  buildInputs = [
+    hiredis
+    jansson
+  ];
+
+  meta = {
+    description = "nginx module for the OIDC";
+    homepage = "https://github.com/kjdev/nginx-oidc";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ nyanloutre ];
+  };
+})
