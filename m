From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nixos-vars: Bind mount more paths in the bubblewrap sandbox
Date: Wed, 29 Jul 2026 18:51:45 +0000
Message-ID: <547171.patch.4e5e3003b648@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/4e5e3003b6483f7e1c16f5acf04f140d52c8a5d7
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/nix_vars/generate.py | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
index 16606f8667db..271f2029187d 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -107,6 +107,12 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 							"/nix/store",
 							"/nix/store",
 							"--ro-bind",
+							"/bin",
+							"/bin",
+							"--ro-bind",
+							"/usr/bin",
+							"/usr/bin",
+							"--ro-bind",
 							in_dir,
 							in_dir,
 							"--ro-bind",
