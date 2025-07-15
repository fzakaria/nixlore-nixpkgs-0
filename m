From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] limine-install: fix profile enumeration
Date: Tue, 15 Jul 2025 08:22:06 +0000
Message-ID: <425326.patch.5fc31ce1b8f1@nixpkgs.nixlore.dev>
In-Reply-To: <425326@nixpkgs.nixlore.dev>
References: <425326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425326/commits/5fc31ce1b8f1299f300f05aad02b7c25b24fd944
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #425158.

(cherry picked from commit 6baed48380f1f5b78ffd767b7694915a0a7d281d)
---
 nixos/modules/system/boot/loader/limine/limine-install.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 9a8be6ee49fc..d7dd5764ef26 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -274,7 +274,7 @@ def main():
     profiles = [('system', get_gens())]
 
     for profile in get_profiles():
-        profiles += (profile, get_gens(profile))
+        profiles += [(profile, get_gens(profile))]
 
     timeout = config('timeout')
     editor_enabled = 'yes' if config('enableEditor') else 'no'
