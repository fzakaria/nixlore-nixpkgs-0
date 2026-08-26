From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gclient2nix: fix for electron_44
Date: Wed, 26 Aug 2026 19:03:38 +0000
Message-ID: <556809.patch.fbc9efcbf2a2@nixpkgs.nixlore.dev>
In-Reply-To: <556809@nixpkgs.nixlore.dev>
References: <556809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556809/commits/fbc9efcbf2a286131bcf0ae42a69b5d0f34d9b0c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error:

```
ValueError: invalid "and" operand 'checkout_s390' (inside 'checkout_linux and checkout_s390 and non_git_source')
```
---
 pkgs/by-name/gc/gclient2nix/gclient2nix.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gc/gclient2nix/gclient2nix.py b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
index 214b0da47f67..02f82c1c5017 100755
--- a/pkgs/by-name/gc/gclient2nix/gclient2nix.py
+++ b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
@@ -94,7 +94,7 @@ class Repo:
             {
                 **{
                 f"checkout_{platform}": platform == "linux"
-                for platform in ["ios", "chromeos", "android", "mac", "win", "linux", "fuchsia"]
+                for platform in ["ios", "chromeos", "android", "mac", "win", "linux", "fuchsia", "s390"]
                 },
                 **{
                 f"checkout_{arch}": True
