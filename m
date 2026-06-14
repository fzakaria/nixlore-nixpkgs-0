From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: Fix SAML authentication
Date: Sun, 14 Jun 2026 17:13:48 +0000
Message-ID: <531722.patch.10b91b95431a@nixpkgs.nixlore.dev>
In-Reply-To: <531722@nixpkgs.nixlore.dev>
References: <531722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531722/commits/10b91b95431ab35f873502af9c557988ed4f92bc
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/python-env.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ce/ceph/python-env.nix b/pkgs/by-name/ce/ceph/python-env.nix
index 8d50840196aa..78c5df5a17f2 100644
--- a/pkgs/by-name/ce/ceph/python-env.nix
+++ b/pkgs/by-name/ce/ceph/python-env.nix
@@ -43,6 +43,9 @@ ceph-python.withPackages (
     cryptography
     jsonpatch
 
+    # src/pybind/mgr/dashboard/services/sso.py
+    python3-saml
+
     # src/tools/cephfs/shell/setup.py
     cmd2
     colorama
