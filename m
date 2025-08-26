From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] geoblock: init at 0.3.3
Date: Tue, 26 Aug 2025 10:15:21 +0000
Message-ID: <437073.patch.62595b8d2e3f@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073/commits/62595b8d2e3facec8601d1326cf9a70117229223
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/ge/geoblock/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/ge/geoblock/package.nix

diff --git a/pkgs/by-name/ge/geoblock/package.nix b/pkgs/by-name/ge/geoblock/package.nix
new file mode 100644
index 000000000000..46b57c9bb422
--- /dev/null
+++ b/pkgs/by-name/ge/geoblock/package.nix
@@ -0,0 +1,21 @@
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
+      sigmasquadron
+    ];
+  };
+}
