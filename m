From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grafana: Add versionCheckHook
Date: Fri, 28 Nov 2025 15:48:07 +0000
Message-ID: <465967.patch.49bb51104cc0@nixpkgs.nixlore.dev>
In-Reply-To: <465967@nixpkgs.nixlore.dev>
References: <465967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465967/commits/49bb51104cc024c9ab5e243ec139e444426d75d8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 3d6754de85f3..c4075ff4149b 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -15,6 +15,7 @@
   xcbuild,
   faketty,
   nodejs,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -133,6 +134,11 @@ buildGoModule (finalAttrs: {
     cp -r public conf $out/share/grafana/
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   postFixup = ''
     while read line; do
       remove-references-to -t $offlineCache "$line"
