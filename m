From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unifiedpush-common-proxies: rename to common-proxies
Date: Sun, 27 Sep 2026 13:44:25 +0000
Message-ID: <567500.patch.d6ee554cf65a@nixpkgs.nixlore.dev>
In-Reply-To: <567500@nixpkgs.nixlore.dev>
References: <567500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567500/commits/d6ee554cf65a49bb54ca2eb725ee216178a029f3
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/common-proxies/package.nix    | 30 +++++++++++++++++++
 .../un/unifiedpush-common-proxies/package.nix | 27 -----------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 31 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/co/common-proxies/package.nix
 delete mode 100644 pkgs/by-name/un/unifiedpush-common-proxies/package.nix

diff --git a/pkgs/by-name/co/common-proxies/package.nix b/pkgs/by-name/co/common-proxies/package.nix
new file mode 100644
index 000000000000..96cf82086094
--- /dev/null
+++ b/pkgs/by-name/co/common-proxies/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromCodeberg,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "common-proxies";
+  version = "3.1.0";
+
+  src = fetchFromCodeberg {
+    owner = "UnifiedPush";
+    repo = "common-proxies";
+    rev = finalAttrs.version;
+    hash = "sha256-VRxwEsQt1LlcMIMEkGqkVtMrqJ7f4tYh3OExE9VITh4=";
+  };
+
+  vendorHash = "sha256-rGsSuO7cnb9e4A1SnIwfgfz4vu18JzxKtLnDfCSQqck=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Set of rewrite proxies and gateways for UnifiedPush";
+    homepage = "https://github.com/UnifiedPush/common-proxies";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.zimward ];
+    mainProgram = "common-proxies";
+  };
+})
diff --git a/pkgs/by-name/un/unifiedpush-common-proxies/package.nix b/pkgs/by-name/un/unifiedpush-common-proxies/package.nix
deleted file mode 100644
index 068ac02a1461..000000000000
--- a/pkgs/by-name/un/unifiedpush-common-proxies/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromCodeberg,
-  buildGoModule,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "unifiedpush-common-proxies";
-  version = "3.1.0";
-
-  src = fetchFromCodeberg {
-    owner = "UnifiedPush";
-    repo = "common-proxies";
-    rev = finalAttrs.version;
-    sha256 = "sha256-VRxwEsQt1LlcMIMEkGqkVtMrqJ7f4tYh3OExE9VITh4=";
-  };
-
-  vendorHash = "sha256-rGsSuO7cnb9e4A1SnIwfgfz4vu18JzxKtLnDfCSQqck=";
-
-  meta = {
-    description = "Set of rewrite proxies and gateways for UnifiedPush";
-    homepage = "https://github.com/UnifiedPush/common-proxies";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.zimward ];
-    mainProgram = "common-proxies";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f5d1e3ca68b5..037a15ae799c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2625,6 +2625,7 @@ mapAliases {
   uhttpmock_1_0 = warnAlias "'uhttpmock_1_0' has been renamed to 'uhttpmock'" uhttpmock; # Added 2026-05-30
   unicap = throw "'unicap' has been removed because it is unmaintained"; # Added 2025-05-17
   unifi-poller = throw "'unifi-poller' has been renamed to/replaced by 'unpoller'"; # Converted to throw 2025-10-27
+  unifiedpush-common-proxies = warnAlias "'unifiedpush-common-proxies' has been renamed to 'common-proxies'" common-proxies; # Added 2026-09-27
   unixODBC = warnAlias "'unixODBC' has been renamed to 'unixodbc'" unixodbc; # Added 2026-02-12
   unixODBCDrivers = warnAlias "'unixODBCDrivers' has been renamed to 'unixodbcDrivers'" unixodbcDrivers; # Added 2026-02-12
   unrar_6 = throw "'unrar_6' has been renamed to/replaced by 'unrar'"; # Added 2026-03-11
