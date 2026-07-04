From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] firefox-beta: migrate to by-name
Date: Sat, 04 Jul 2026 23:44:58 +0000
Message-ID: <538533.patch.bc10f61e3948@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/bc10f61e3948478c11c19e5b894557ea11812163
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox-beta/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix          | 1 -
 2 files changed, 6 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fi/firefox-beta/package.nix

diff --git a/pkgs/by-name/fi/firefox-beta/package.nix b/pkgs/by-name/fi/firefox-beta/package.nix
new file mode 100644
index 000000000000..e2ee80df8ba8
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-beta/package.nix
@@ -0,0 +1,6 @@
+{
+  wrapFirefox,
+  firefox-beta-unwrapped,
+}:
+
+wrapFirefox firefox-beta-unwrapped { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d71ceb550b4..aa8bffaecfd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8674,7 +8674,6 @@ with pkgs;
 
   firefox-esr-140-unwrapped = firefox-esr-unwrapped;
 
-  firefox-beta = wrapFirefox firefox-beta-unwrapped { };
   firefox-devedition = wrapFirefox firefox-devedition-unwrapped { };
 
   firefox-esr-140 = wrapFirefox firefox-esr-140-unwrapped {
