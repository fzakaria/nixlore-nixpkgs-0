From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2-agent: restore backwards compatibility
Date: Tue, 07 Apr 2026 00:25:12 +0000
Message-ID: <507434.patch.3f22d053d1c9@nixpkgs.nixlore.dev>
In-Reply-To: <507434@nixpkgs.nixlore.dev>
References: <507434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507434/commits/3f22d053d1c9e14e6e70ed6c53b9a488fd13e768
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icinga2-agent/package.nix | 27 +++++++++++++++--------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ic/icinga2-agent/package.nix b/pkgs/by-name/ic/icinga2-agent/package.nix
index 4e5551a90e18..4b40018e6a16 100644
--- a/pkgs/by-name/ic/icinga2-agent/package.nix
+++ b/pkgs/by-name/ic/icinga2-agent/package.nix
@@ -1,9 +1,18 @@
-{ icinga2 }:
-icinga2.override {
-  nameSuffix = "-agent";
-  withMysql = false;
-  withNotification = false;
-  withIcingadb = false;
-  withPerfdata = false;
-  withOtel = false;
-}
+{
+  icinga2,
+  ...
+}@args:
+
+(icinga2.override (
+  {
+    withMysql = false;
+    withNotification = false;
+    withIcingadb = false;
+    withPerfdata = false;
+    withOtel = false;
+  }
+  // removeAttrs args [ "icinga2" ]
+)).overrideAttrs
+  (old: {
+    pname = "icinga2-agent";
+  })
