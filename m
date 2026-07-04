From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] firefox: migrate to by-name
Date: Sat, 04 Jul 2026 23:44:57 +0000
Message-ID: <538533.patch.971e6cb5edc5@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/971e6cb5edc5a29645121670aeac0d0b526a3144
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix     | 1 -
 2 files changed, 6 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fi/firefox/package.nix

diff --git a/pkgs/by-name/fi/firefox/package.nix b/pkgs/by-name/fi/firefox/package.nix
new file mode 100644
index 000000000000..702e3c5cfe29
--- /dev/null
+++ b/pkgs/by-name/fi/firefox/package.nix
@@ -0,0 +1,6 @@
+{
+  wrapFirefox,
+  firefox-unwrapped,
+}:
+
+wrapFirefox firefox-unwrapped { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5816ac95d66d..7d71ceb550b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8674,7 +8674,6 @@ with pkgs;
 
   firefox-esr-140-unwrapped = firefox-esr-unwrapped;
 
-  firefox = wrapFirefox firefox-unwrapped { };
   firefox-beta = wrapFirefox firefox-beta-unwrapped { };
   firefox-devedition = wrapFirefox firefox-devedition-unwrapped { };
 
