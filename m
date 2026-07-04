From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] firefox-bin: migrate to by-name
Date: Sat, 04 Jul 2026 23:44:56 +0000
Message-ID: <538533.patch.72becbc9a94b@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/72becbc9a94be197e9516bd5a778ff35dd51ac5e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox-bin/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix         | 4 ----
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/fi/firefox-bin/package.nix

diff --git a/pkgs/by-name/fi/firefox-bin/package.nix b/pkgs/by-name/fi/firefox-bin/package.nix
new file mode 100644
index 000000000000..611228f495de
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-bin/package.nix
@@ -0,0 +1,8 @@
+{
+  wrapFirefox,
+  firefox-bin-unwrapped,
+}:
+
+wrapFirefox firefox-bin-unwrapped {
+  pname = "firefox-bin";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1334c9b64ec..5816ac95d66d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8685,10 +8685,6 @@ with pkgs;
   };
   firefox-esr = firefox-esr-140;
 
-  firefox-bin = wrapFirefox firefox-bin-unwrapped {
-    pname = "firefox-bin";
-  };
-
   firefoxpwa = wrapFirefox firefoxpwa-unwrapped { };
 
   librewolf = wrapFirefox librewolf-unwrapped {
