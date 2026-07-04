From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] firefoxpwa: migrate to by-name
Date: Sat, 04 Jul 2026 23:45:03 +0000
Message-ID: <538533.patch.277bfd99c72e@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/277bfd99c72e1a78db20c89c79f64454c5dafa06
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefoxpwa/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fi/firefoxpwa/package.nix

diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
new file mode 100644
index 000000000000..109fdf12a7e0
--- /dev/null
+++ b/pkgs/by-name/fi/firefoxpwa/package.nix
@@ -0,0 +1,6 @@
+{
+  wrapFirefox,
+  firefoxpwa-unwrapped,
+}:
+
+wrapFirefox firefoxpwa-unwrapped { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 736fbb20c20d..0fe80e654aad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8676,8 +8676,6 @@ with pkgs;
 
   firefox-esr-140 = firefox-esr;
 
-  firefoxpwa = wrapFirefox firefoxpwa-unwrapped { };
-
   librewolf = wrapFirefox librewolf-unwrapped {
     inherit (librewolf-unwrapped) extraPrefsFiles extraPoliciesFiles;
     libName = "librewolf";
