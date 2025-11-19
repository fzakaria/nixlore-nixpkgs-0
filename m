From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystfel-headless: migrate to by-name
Date: Wed, 19 Nov 2025 14:51:19 +0000
Message-ID: <463205.patch.d5000c9f6e4f@nixpkgs.nixlore.dev>
In-Reply-To: <463205@nixpkgs.nixlore.dev>
References: <463205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463205/commits/d5000c9f6e4f3b3ece6ae1157f09d614fee3ea33
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crystfel-headless/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 11 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cr/crystfel-headless/package.nix

diff --git a/pkgs/by-name/cr/crystfel-headless/package.nix b/pkgs/by-name/cr/crystfel-headless/package.nix
new file mode 100644
index 000000000000..73cb8a7bfe5a
--- /dev/null
+++ b/pkgs/by-name/cr/crystfel-headless/package.nix
@@ -0,0 +1,11 @@
+{
+  crystfel,
+  ...
+}@args:
+
+crystfel.override (
+  {
+    withGui = false;
+  }
+  // removeAttrs args [ "crystfel" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c44bef50ed6..5612e077ef09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1444,8 +1444,6 @@ with pkgs;
     else
       throw "freshBootstrapTools: unknown hostPlatform ${stdenv.hostPlatform.config}";
 
-  crystfel-headless = crystfel.override { withGui = false; };
-
   inherit (callPackages ../tools/security/bitwarden-directory-connector { })
     bitwarden-directory-connector-cli
     bitwarden-directory-connector
