From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfetto-sdk: init at 58.3
Date: Fri, 04 Sep 2026 13:18:30 +0000
Message-ID: <559884.patch.6ab4307de0cc@nixpkgs.nixlore.dev>
In-Reply-To: <559884@nixpkgs.nixlore.dev>
References: <559884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559884/commits/6ab4307de0ccbbb2c51a36ec3610280fcfebd433
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfetto-sdk/package.nix | 7 +++++++
 pkgs/by-name/pe/perfetto/package.nix     | 4 ++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/pe/perfetto-sdk/package.nix

diff --git a/pkgs/by-name/pe/perfetto-sdk/package.nix b/pkgs/by-name/pe/perfetto-sdk/package.nix
new file mode 100644
index 000000000000..30ffc38d2a3b
--- /dev/null
+++ b/pkgs/by-name/pe/perfetto-sdk/package.nix
@@ -0,0 +1,7 @@
+{
+  perfetto,
+  ...
+}@args:
+
+# Alias to perfetto.sdk to improve discoverability
+(perfetto.override (removeAttrs args [ "perfetto" ])).sdk
diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
index 9cb320f68788..dbc6e506f0d7 100644
--- a/pkgs/by-name/pe/perfetto/package.nix
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -239,6 +239,10 @@ stdenv.mkDerivation (finalAttrs: {
           runHook postInstall
         '';
 
+        passthru = {
+          inherit (finalAttrs.passthru) updateScript tests;
+        };
+
         meta = {
           inherit (finalAttrs.meta)
             homepage
