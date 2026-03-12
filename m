From: "John Boyd" <john@coldnoise.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/luksroot: fix YubiKey two-factor passphrase retry
Date: Thu, 12 Mar 2026 18:20:50 +0000
Message-ID: <499335.patch.386a9b78af51@nixpkgs.nixlore.dev>
In-Reply-To: <499335@nixpkgs.nixlore.dev>
References: <499335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499335/commits/386a9b78af51bb3505d9bc325f5b4a4fddac4715
X-GitHub-Login: nullcopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When YubiKey two-factor authentication fails, the cached passphrase
was not being cleared, causing subsequent retry attempts to reuse
the same incorrect passphrase instead of prompting the user for a
new one.

Add `rm -f /crypt-ramfs/passphrase` on authentication failure,
matching the behavior of `do_open_passphrase` and `do_open_gpg_card`.
---
 nixos/modules/system/boot/luksroot.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 724cdd7c9c7c..1ae7817567ea 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -396,6 +396,8 @@ let
                 else
                     opened=false
                     echo "Authentication failed!"
+                    # Ask for a different passphrase
+                    rm -f /crypt-ramfs/passphrase
                 fi
             done
 
