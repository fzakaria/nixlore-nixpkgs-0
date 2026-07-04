From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] librewolf: migrate to by-name
Date: Sat, 04 Jul 2026 23:45:04 +0000
Message-ID: <538533.patch.fe7790287cca@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/fe7790287cca16bb79df3af446113f550da529df
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix       | 5 -----
 2 files changed, 9 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/li/librewolf/package.nix

diff --git a/pkgs/by-name/li/librewolf/package.nix b/pkgs/by-name/li/librewolf/package.nix
new file mode 100644
index 000000000000..c1d055fea9d8
--- /dev/null
+++ b/pkgs/by-name/li/librewolf/package.nix
@@ -0,0 +1,9 @@
+{
+  wrapFirefox,
+  librewolf-unwrapped,
+}:
+
+wrapFirefox librewolf-unwrapped {
+  inherit (librewolf-unwrapped) extraPrefsFiles extraPoliciesFiles;
+  libName = "librewolf";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0fe80e654aad..0f11d165a220 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8676,11 +8676,6 @@ with pkgs;
 
   firefox-esr-140 = firefox-esr;
 
-  librewolf = wrapFirefox librewolf-unwrapped {
-    inherit (librewolf-unwrapped) extraPrefsFiles extraPoliciesFiles;
-    libName = "librewolf";
-  };
-
   librewolf-bin = wrapFirefox librewolf-bin-unwrapped {
     pname = "librewolf-bin";
     extraPrefsFiles = [
