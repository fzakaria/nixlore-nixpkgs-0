From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] librewolf-bin: migrate to by-name
Date: Sat, 04 Jul 2026 23:45:05 +0000
Message-ID: <538533.patch.922c180fec9c@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/922c180fec9cbe56ae3bef085eae414c14a0f5d8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin/package.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix           | 10 ----------
 2 files changed, 14 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/li/librewolf-bin/package.nix

diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
new file mode 100644
index 000000000000..247a917b3bb2
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -0,0 +1,14 @@
+{
+  wrapFirefox,
+  librewolf-bin-unwrapped,
+}:
+
+wrapFirefox librewolf-bin-unwrapped {
+  pname = "librewolf-bin";
+  extraPrefsFiles = [
+    "${librewolf-bin-unwrapped}/lib/librewolf-bin-${librewolf-bin-unwrapped.version}/librewolf.cfg"
+  ];
+  extraPoliciesFiles = [
+    "${librewolf-bin-unwrapped}/lib/librewolf-bin-${librewolf-bin-unwrapped.version}/distribution/extra-policies.json"
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f11d165a220..67b61ac5f698 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8676,16 +8676,6 @@ with pkgs;
 
   firefox-esr-140 = firefox-esr;
 
-  librewolf-bin = wrapFirefox librewolf-bin-unwrapped {
-    pname = "librewolf-bin";
-    extraPrefsFiles = [
-      "${librewolf-bin-unwrapped}/lib/librewolf-bin-${librewolf-bin-unwrapped.version}/librewolf.cfg"
-    ];
-    extraPoliciesFiles = [
-      "${librewolf-bin-unwrapped}/lib/librewolf-bin-${librewolf-bin-unwrapped.version}/distribution/extra-policies.json"
-    ];
-  };
-
   floorp-bin = wrapFirefox floorp-bin-unwrapped {
     pname = "floorp-bin";
   };
