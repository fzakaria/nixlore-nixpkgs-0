From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] nixfmt-classic: simplify removal stub
Date: Wed, 19 Aug 2026 10:13:24 +0000
Message-ID: <554240.patch.a1be6e7d3ec1@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/a1be6e7d3ec123b4b0692354f116b8bb6688468b
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The oldest supported release is now 26.05.
---
 pkgs/top-level/aliases.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 705dba3801ff..dafc3c7d20aa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1784,16 +1784,7 @@ mapAliases {
   nix-plugin-pijul = throw "nix-plugin-pijul has been removed due to being discontinued"; # Added 2025-05-18
   nix_2_3 = throw "'nix_2_3' has been removed, because it was unmaintained and insecure."; # Converted to throw 2025-07-24
   nixbang = throw "'nixbang' has been removed because it was unmaintained upstream. Use nix-shell shebang instead'"; # Added 2026-07-02
-  nixfmt-classic =
-    (
-      if lib.oldestSupportedReleaseIsAtLeast 2605 then
-        throw "nixfmt-classic has been removed as it is deprecated and unmaintained."
-      else if lib.oldestSupportedReleaseIsAtLeast 2511 then
-        warnAlias "nixfmt-classic is deprecated and unmaintained. We recommend switching to nixfmt."
-      else
-        lib.id
-    )
-      haskellPackages.nixfmt.bin;
+  nixfmt-classic = throw "nixfmt-classic has been removed as it is deprecated and unmaintained." haskellPackages.nixfmt.bin; # Converted to throw 2026-07-01
   nixfmt-rfc-style =
     if lib.oldestSupportedReleaseIsAtLeast 2511 then
       warnAlias "nixfmt-rfc-style is now the same as pkgs.nixfmt which should be used instead." nixfmt # Added 2025-07-14
