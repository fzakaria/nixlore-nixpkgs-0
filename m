From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.firewalld: wait until state is running
Date: Fri, 12 Jun 2026 08:18:47 +0000
Message-ID: <530978.patch.e789bb2f0f8f@nixpkgs.nixlore.dev>
In-Reply-To: <530978@nixpkgs.nixlore.dev>
References: <530978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530978/commits/e789bb2f0f8fcafeb34d65934f9a8cc600bbc848
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df041989dcefc12a8a60ba50df25548623a589e8)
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
 
