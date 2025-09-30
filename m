From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] cygwin: init top-level attribute set
Date: Tue, 30 Sep 2025 21:30:51 +0000
Message-ID: <447586.patch.f10d31db7969@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/f10d31db796969ab0a541e7906610094b987d556
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/os-specific/cygwin/default.nix

diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
new file mode 100644
index 000000000000..d4832aaa360d
--- /dev/null
+++ b/pkgs/os-specific/cygwin/default.nix
@@ -0,0 +1,18 @@
+{
+  makeScopeWithSplicing',
+  generateSplicesForMkScope,
+}:
+
+let
+  otherSplices = generateSplicesForMkScope "cygwin";
+in
+makeScopeWithSplicing' {
+  inherit otherSplices;
+  f =
+    self:
+    let
+      callPackage = self.callPackage;
+    in
+    {
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07606034efeb..8680aeb4055c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10757,6 +10757,8 @@ with pkgs;
 
   windows = recurseIntoAttrs (callPackages ../os-specific/windows { });
 
+  cygwin = recurseIntoAttrs (callPackages ../os-specific/cygwin { });
+
   wpa_supplicant = callPackage ../os-specific/linux/wpa_supplicant { };
 
   wpa_supplicant_gui = libsForQt5.callPackage ../os-specific/linux/wpa_supplicant/gui.nix { };
