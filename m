From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] geoblock: init at 0.3.3
Date: Mon, 16 Feb 2026 10:01:42 +0000
Message-ID: <490985.patch.d196bcba3432@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985/commits/d196bcba343242afa2b6fda0baeb266a835153b5
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/ge/geoblock/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/ge/geoblock/package.nix

diff --git a/pkgs/by-name/ge/geoblock/package.nix b/pkgs/by-name/ge/geoblock/package.nix
new file mode 100644
index 000000000000..8ff2698d2781
--- /dev/null
+++ b/pkgs/by-name/ge/geoblock/package.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  fetchTraefikPlugin,
+}:
+
+fetchTraefikPlugin {
+  plugin = "geoblock";
+  owner = "PascalMinder";
+  version = "0.3.3";
+  hash = "sha256-gLhihjsBJEKGzpIwWzu/zmvLJbqnqXsF8ZiJWWKwDIA=";
+
+  meta = {
+    description = "Traefik plugin that denies requests based on country of origin";
+    homepage = "https://plugins.traefik.io/plugins/62d6ce04832ba9805374d62c/geo-block";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jackr
+    ];
+  };
+}
