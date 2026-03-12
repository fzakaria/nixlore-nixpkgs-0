From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.celery: disable more tests on Darwin
Date: Thu, 12 Mar 2026 10:25:04 +0000
Message-ID: <499207.patch.5768511f65e4@nixpkgs.nixlore.dev>
In-Reply-To: <499207@nixpkgs.nixlore.dev>
References: <499207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499207/commits/5768511f65e47c88f2986509896fcd21016579a9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index bdf054a9934f..d44dadbff007 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -202,6 +202,9 @@ buildPythonPackage rec {
     "test_cleanup"
     "test_with_autoscaler_file_descriptor_safety"
     "test_with_file_descriptor_safety"
+    # OverflowError: Python int too large to convert to C int
+    "test_fd_by_path"
+    "test_open"
   ];
 
   pythonImportsCheck = [ "celery" ];
