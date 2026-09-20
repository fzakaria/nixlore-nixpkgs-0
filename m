From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] networkmanager-sstp: Mark as vulnerable to CVE-2026-91837
Date: Sun, 20 Sep 2026 23:17:47 +0000
Message-ID: <565371.patch.26fa5cd1cdc8@nixpkgs.nixlore.dev>
In-Reply-To: <565371@nixpkgs.nixlore.dev>
References: <565371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565371/commits/26fa5cd1cdc8be4fbd4eb60c34a51c3196d3595a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blogs.gnome.org/mcatanzaro/2026/09/15/privilege-escalation-vulnerabilities-in-networkmanager-plugins/

Unmaintained upstream and no patch currently available:
https://gitlab.gnome.org/GNOME/network-manager-sstp/-/work_items/67

(cherry picked from commit 8eced6a02d4119f938c3bb792b2ed9c59a494b10)
---
 pkgs/by-name/ne/networkmanager-sstp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
index 42df1b088fa8..e394ba6ba658 100644
--- a/pkgs/by-name/ne/networkmanager-sstp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-sstp/package.nix
@@ -78,6 +78,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "NetworkManager's sstp plugin";
     inherit (networkmanager.meta) maintainers teams platforms;
+    knownVulnerabilities = [
+      "CVE-2026-91838"
+    ];
     license = lib.licenses.gpl2Plus;
   };
 }
