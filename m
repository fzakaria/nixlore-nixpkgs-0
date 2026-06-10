From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] maintainers/scripts/coverage.nix: filter empty attrs
Date: Wed, 10 Jun 2026 00:56:20 +0000
Message-ID: <530162.patch.12d6c3afc465@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162/commits/12d6c3afc4652c2afe1824c93cda14eaa5509e4f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/scripts/coverage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/coverage.nix b/maintainers/scripts/coverage.nix
index 906c8925b5de..0cd5da4a2d47 100644
--- a/maintainers/scripts/coverage.nix
+++ b/maintainers/scripts/coverage.nix
@@ -250,7 +250,7 @@ let
     let
       updateScript = get-script package;
     in
-    {
+    lib.filterAttrsRecursive (_: v: v != { }) {
       name = package.name;
       pname = lib.getName package;
       version = lib.getVersion package;
