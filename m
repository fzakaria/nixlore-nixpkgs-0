From: "Johann Hackler" <johann.hackler@fokus.fraunhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencloud-oidc-webfinger-proxy: init package
Date: Sat, 08 Nov 2025 17:40:37 +0000
Message-ID: <459819.patch.1ac28697b8d4@nixpkgs.nixlore.dev>
In-Reply-To: <459819@nixpkgs.nixlore.dev>
References: <459819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459819/commits/1ac28697b8d48948de2e1fa9bb5a98d935056501
X-GitHub-Login: hajoha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/op/opencloud-oidc-webfinger-proxy/package.nix

diff --git a/pkgs/by-name/op/opencloud-oidc-webfinger-proxy/package.nix b/pkgs/by-name/op/opencloud-oidc-webfinger-proxy/package.nix
new file mode 100644
index 000000000000..1417914df4ae
--- /dev/null
+++ b/pkgs/by-name/op/opencloud-oidc-webfinger-proxy/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+buildGoModule rec {
+  pname = "opencloud-oidc-webfinger-proxy";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "2bros-group";
+    repo = "opencloud-oidc-webfinger-proxy";
+    rev = "v${version}";
+    hash = "sha256-dI8rm/7Xly0cDjRYxKv6l6b2003YMcwz0k77KxBu/AU=";
+  };
+
+  # Generate a minimal go.mod before building because upstream does not provide one.
+  preBuild = ''
+    if [ ! -f go.mod ]; then
+      echo "module github.com/2bros-group/opencloud-oidc-webfinger-proxy" > go.mod
+      go mod tidy
+    fi
+  '';
+
+  vendorHash = null;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  meta = {
+    description = "A lightweight Go-based reverse proxy that dynamically rewrites href fields in WebFinger responses for OpenID Connect (OIDC) clients.";
+    homepage = "https://github.com/2bros-group/opencloud-oidc-webfinger-proxy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hajoha ];
+    platforms = lib.platforms.all;
+  };
+}
