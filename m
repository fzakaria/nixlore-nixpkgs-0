From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stratisroot: remove aes_generic
Date: Sun, 29 Mar 2026 21:13:15 +0000
Message-ID: <504812.patch.984ec8fe43dd@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812/commits/984ec8fe43dd806833c7cbf75cfad0836ca4cc7b
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With kernel versions at 7.0 or greater, `aes_generic` no longer exists
and is now just called `aes`. The `aes` module alias has existed since
at least 5.10 (the oldest kernel currently in nixpkgs), so is sufficient
to load `aes_generic` on older kernels.
---
 nixos/modules/system/boot/stratisroot.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/stratisroot.nix b/nixos/modules/system/boot/stratisroot.nix
index 1f91192c93c1..349133ab540c 100644
--- a/nixos/modules/system/boot/stratisroot.nix
+++ b/nixos/modules/system/boot/stratisroot.nix
@@ -76,7 +76,6 @@ in
       ]
       ++ [
         "aes"
-        "aes_generic"
         "blowfish"
         "twofish"
         "serpent"
