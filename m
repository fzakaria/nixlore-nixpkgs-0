From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] iptables-legacy: migrate to by-name
Date: Tue, 21 Apr 2026 16:03:58 +0000
Message-ID: <512129.patch.5db630dd9dfd@nixpkgs.nixlore.dev>
In-Reply-To: <512129@nixpkgs.nixlore.dev>
References: <512129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512129/commits/5db630dd9dfd8e9cdca7ca328c070b76278130b8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iptables-legacy/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix             |  1 -
 2 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ip/iptables-legacy/package.nix

diff --git a/pkgs/by-name/ip/iptables-legacy/package.nix b/pkgs/by-name/ip/iptables-legacy/package.nix
new file mode 100644
index 000000000000..da3f0ab09f4a
--- /dev/null
+++ b/pkgs/by-name/ip/iptables-legacy/package.nix
@@ -0,0 +1,11 @@
+{
+  iptables,
+  ...
+}@args:
+
+(iptables.override (
+  {
+    nftablesCompat = false;
+  }
+  // removeAttrs args [ "iptables" ]
+))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e407596263d9..868da99eb942 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8444,7 +8444,6 @@ with pkgs;
   iputils = hiPrio (callPackage ../os-specific/linux/iputils { });
   # hiPrio for collisions with inetutils (ping)
 
-  iptables-legacy = callPackage ../os-specific/linux/iptables { nftablesCompat = false; };
   iptables-nftables-compat = iptables;
 
   jool-cli = callPackage ../os-specific/linux/jool/cli.nix { };
