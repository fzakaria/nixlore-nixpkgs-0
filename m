From: "LucasOe" <github@lucasoe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/perlless: disable `programs.command-not-found`
Date: Wed, 09 Sep 2026 12:20:25 +0000
Message-ID: <561587.patch.35313f591776@nixpkgs.nixlore.dev>
In-Reply-To: <561587@nixpkgs.nixlore.dev>
References: <561587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561587/commits/35313f5917768bfcedba1d8daa5609532ba1c4b2
X-GitHub-Login: LucasOe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts f16c269 because of 213f129.

`programs.command-not-found` is enabled by default when using a tarball
from channels.nixos.org instead of GitHub.
---
 nixos/modules/profiles/perlless.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index 387a64723043..0399a7df2103 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -11,6 +11,7 @@
   environment.defaultPackages = lib.mkDefault [ ];
   documentation.info.enable = lib.mkDefault false;
   documentation.nixos.enable = lib.mkDefault false;
+  programs.command-not-found.enable = lib.mkDefault false;
 
   # Check that the system does not contain a Nix store path that contains the
   # string "perl".
