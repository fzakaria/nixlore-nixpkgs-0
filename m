From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfal2: fix build with gcc 16
Date: Tue, 06 Oct 2026 08:23:14 +0000
Message-ID: <570806.patch.16e8f0c338cd@nixpkgs.nixlore.dev>
In-Reply-To: <570806@nixpkgs.nixlore.dev>
References: <570806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570806/commits/16e8f0c338cd55a9ebc454acf576c072acb6f013
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gf/gfal2/fix-tape-endpoint-info-aggregate.patch   | 11 +++++++++++
 pkgs/by-name/gf/gfal2/package.nix                     |  5 +++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/gf/gfal2/fix-tape-endpoint-info-aggregate.patch

diff --git a/pkgs/by-name/gf/gfal2/fix-tape-endpoint-info-aggregate.patch b/pkgs/by-name/gf/gfal2/fix-tape-endpoint-info-aggregate.patch
new file mode 100644
index 000000000000..c58c3c893d3a
--- /dev/null
+++ b/pkgs/by-name/gf/gfal2/fix-tape-endpoint-info-aggregate.patch
@@ -0,0 +1,11 @@
+--- a/src/plugins/http/gfal_http_plugin.h
++++ b/src/plugins/http/gfal_http_plugin.h
+@@ -95,8 +95,6 @@
+         std::string sitename;
+         std::string uri;
+         std::string version;
+-
+-        tape_endpoint_info() = default;
+     } tape_endpoint_info_t;
+
+     typedef std::map<std::string, bool> TokenAccessMap;
diff --git a/pkgs/by-name/gf/gfal2/package.nix b/pkgs/by-name/gf/gfal2/package.nix
index 9d18aa943cea..e621f2c396e4 100644
--- a/pkgs/by-name/gf/gfal2/package.nix
+++ b/pkgs/by-name/gf/gfal2/package.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Dt6xA7U4aPKFZmO2iAiYM99w5ZIZNQJ+JXzuVItIlBM=";
   };
 
+  patches = [
+    # gcc 16: C++20 drops aggregate init for structs with a defaulted ctor
+    ./fix-tape-endpoint-info-aggregate.patch
+  ];
+
   passthru.enablePluginStatus = {
     # TODO: Change back to `true` once dcap is fixed on Darwin.
     dcap = !dcap.meta.broken;
