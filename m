From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] liquibase: fix license
Date: Wed, 19 Aug 2026 23:28:11 +0000
Message-ID: <554516.patch.b89c67ef4160@nixpkgs.nixlore.dev>
In-Reply-To: <554516@nixpkgs.nixlore.dev>
References: <554516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554516/commits/b89c67ef4160eb211a18e08a8a2ac8616ff77aa5
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Liquibase relicensed at 5.0.0 and nixpkgs followed it across that
boundary without noticing:

  v4.33.0  Apache License 2.0
  v5.0.0   SOFTWARE LICENSE SUBSCRIPTION AND SUPPORT AGREEMENT
  v5.0.3   Functional Source License 1.1, ALv2 Future License

5.0.1 landed here in #448899, an r-ryantm bump whose thread never
mentions the licence, so we have advertised Apache-2.0 for a
source-available product since 2025-10.

The FSL is permissive about use -- internal and commercial use and
professional services are all named as permitted purposes -- but it
forbids "Competing Use", and a field-of-use restriction is not free by
our definition, hence fsl11Asl20 rather than asl20. It is
redistributable, so binaries can still be substituted; what changes for
users is that liquibase now needs allowUnfree.

Each release also carries an irrevocable grant to Apache-2.0 on its
second anniversary, so 5.0.3 becomes ALv2 in 2028-05.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/li/liquibase/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
index 02924c7c7d11..4714f34a377d 100644
--- a/pkgs/by-name/li/liquibase/package.nix
+++ b/pkgs/by-name/li/liquibase/package.nix
@@ -92,7 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.liquibase.org/";
     changelog = "https://raw.githubusercontent.com/liquibase/liquibase/v${finalAttrs.version}/changelog.txt";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
+    # Relicensed at 5.0.0. The FSL permits internal and commercial use but
+    # forbids competing products, so it is unfree by our definition; each
+    # release additionally becomes Apache-2.0 two years after publication.
+    license = lib.licenses.fsl11Asl20;
     maintainers = with lib.maintainers; [ jsoo1 ];
     platforms = with lib.platforms; unix;
   };
