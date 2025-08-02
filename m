From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/59] aliases.nix: convert Plasma 5 aliases to hard throws
Date: Sat, 02 Aug 2025 07:01:59 +0000
Message-ID: <430298.patch.68a3a079c3c8@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/68a3a079c3c84bced219d35eaaf870a1f6ba911b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 420b5c033719..d05e327fa750 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -195,12 +195,9 @@ let
   makePlasma5Throw =
     name:
     throw ''
-      The top-level ${name} alias has been removed.
+      The libsForQt5.${name} package and the corresponding top-level ${name} alias have been removed.
 
-      Please explicitly use kdePackages.${name} for the latest Qt 6-based version,
-      or libsForQt5.${name} for the deprecated Qt 5 version.
-
-      Note that Qt 5 versions of most KDE software will be removed in NixOS 25.11.
+      Please explicitly use kdePackages.${name} for the latest Qt 6-based version.
     '';
 
   plasma5Throws = lib.mapAttrs (k: _: makePlasma5Throw k) deprecatedPlasma5Packages;
