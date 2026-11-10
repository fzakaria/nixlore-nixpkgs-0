From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-themes: fix eval with non-default python
Date: Tue, 10 Nov 2026 18:00:50 +0000
Message-ID: <586299.patch.a7462aee7447@nixpkgs.nixlore.dev>
In-Reply-To: <586299@nixpkgs.nixlore.dev>
References: <586299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586299/commits/a7462aee7447bc779397b0cfc20240689380be65
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9ca0ab1d53c..1f2617e9a725 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9621,6 +9621,8 @@ self: super: with self; {
 
   lerobot = callPackage ../development/python-modules/lerobot { };
 
+  lesscpy = toPythonModule (pkgs.lesscpy.override { python3Packages = self; });
+
   letpot = callPackage ../development/python-modules/letpot { };
 
   leveldb = callPackage ../development/python-modules/leveldb { };
