From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ustream-ssl-mbedtls: migrate to by-name
Date: Fri, 10 Jul 2026 00:12:24 +0000
Message-ID: <540149.patch.e704765aa52f@nixpkgs.nixlore.dev>
In-Reply-To: <540149@nixpkgs.nixlore.dev>
References: <540149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540149/commits/e704765aa52f2785781062edf0b418008ef2ac62
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/ustream-ssl-mbedtls/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix                 | 4 ----
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/us/ustream-ssl-mbedtls/package.nix

diff --git a/pkgs/by-name/us/ustream-ssl-mbedtls/package.nix b/pkgs/by-name/us/ustream-ssl-mbedtls/package.nix
new file mode 100644
index 000000000000..1151457394fb
--- /dev/null
+++ b/pkgs/by-name/us/ustream-ssl-mbedtls/package.nix
@@ -0,0 +1,8 @@
+{
+  ustream-ssl,
+  mbedtls,
+}:
+
+ustream-ssl.override {
+  ssl_implementation = mbedtls;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d46568edbe3d..de480e0b65e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5548,10 +5548,6 @@ with pkgs;
 
   inherit (cosmopolitan) cosmocc;
 
-  ustream-ssl-mbedtls = callPackage ../development/libraries/ustream-ssl {
-    ssl_implementation = mbedtls;
-  };
-
   # Make bdb5 the default as it is the last release under the custom
   # bsd-like license
   db = db5;
