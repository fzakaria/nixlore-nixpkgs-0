From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] firefox-esr: migrate to by-name
Date: Sat, 04 Jul 2026 23:45:00 +0000
Message-ID: <538533.patch.8dabdbf2c9e9@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/8dabdbf2c9e9a87a21879e2257a22f0500c398f2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox-esr/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix         |  7 +------
 2 files changed, 11 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/fi/firefox-esr/package.nix

diff --git a/pkgs/by-name/fi/firefox-esr/package.nix b/pkgs/by-name/fi/firefox-esr/package.nix
new file mode 100644
index 000000000000..e25d04876aa5
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-esr/package.nix
@@ -0,0 +1,10 @@
+{
+  wrapFirefox,
+  firefox-esr-unwrapped,
+}:
+
+wrapFirefox firefox-esr-unwrapped {
+  nameSuffix = "-esr";
+  wmClass = "firefox-esr";
+  icon = "firefox-esr";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4297a297426e..736fbb20c20d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8674,12 +8674,7 @@ with pkgs;
 
   firefox-esr-140-unwrapped = firefox-esr-unwrapped;
 
-  firefox-esr-140 = wrapFirefox firefox-esr-140-unwrapped {
-    nameSuffix = "-esr";
-    wmClass = "firefox-esr";
-    icon = "firefox-esr";
-  };
-  firefox-esr = firefox-esr-140;
+  firefox-esr-140 = firefox-esr;
 
   firefoxpwa = wrapFirefox firefoxpwa-unwrapped { };
 
