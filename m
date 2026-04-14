From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.firewalld: wait until state is running
Date: Tue, 14 Apr 2026 04:16:48 +0000
Message-ID: <509812.patch.df041989dcef@nixpkgs.nixlore.dev>
In-Reply-To: <509812@nixpkgs.nixlore.dev>
References: <509812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509812/commits/df041989dcefc12a8a60ba50df25548623a589e8
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/firewalld.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/firewalld.nix b/nixos/tests/firewalld.nix
index a191fe806354..5c1c34e35ece 100644
--- a/nixos/tests/firewalld.nix
+++ b/nixos/tests/firewalld.nix
@@ -29,6 +29,8 @@
 
     walled.wait_for_unit("firewalld")
     walled.wait_for_unit("httpd")
+    # https://github.com/firewalld/firewalld/issues/1571
+    walled.wait_until_succeeds("firewall-cmd --state")
 
     open.wait_for_unit("network.target")
 
