From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] firefox-devedition: migrate to by-name
Date: Sat, 04 Jul 2026 23:44:59 +0000
Message-ID: <538533.patch.1418fa87bfd2@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/1418fa87bfd28ac5ec5f479facf2f6f3fe88b695
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox-devedition/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                | 2 --
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fi/firefox-devedition/package.nix

diff --git a/pkgs/by-name/fi/firefox-devedition/package.nix b/pkgs/by-name/fi/firefox-devedition/package.nix
new file mode 100644
index 000000000000..df306ef0181f
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-devedition/package.nix
@@ -0,0 +1,6 @@
+{
+  wrapFirefox,
+  firefox-devedition-unwrapped,
+}:
+
+wrapFirefox firefox-devedition-unwrapped { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa8bffaecfd9..4297a297426e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8674,8 +8674,6 @@ with pkgs;
 
   firefox-esr-140-unwrapped = firefox-esr-unwrapped;
 
-  firefox-devedition = wrapFirefox firefox-devedition-unwrapped { };
-
   firefox-esr-140 = wrapFirefox firefox-esr-140-unwrapped {
     nameSuffix = "-esr";
     wmClass = "firefox-esr";
