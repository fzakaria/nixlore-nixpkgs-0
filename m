From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/version: derive the versionSuffix from revisionWithDefault
Date: Mon, 07 Dec 2026 21:24:16 +0000
Message-ID: <598937.patch.a2e17d7cb20c@nixpkgs.nixlore.dev>
In-Reply-To: <598937@nixpkgs.nixlore.dev>
References: <598937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598937/commits/a2e17d7cb20c63f3ab40fd126c7870ee850a45b4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For classic-Nix, we used to compute the `system.nixos.versionSuffix` by
running `git rev-parse` and writing `.version-suffix` file at the root
of the `nixpkgs` checkout. This not only caused a undesirable write to a
directory that the user may not have permissions (e.g., running eval
steps as a normal user and using `--sudo` flag to escalate, for
example), but also needed lots of logic inside `nixos-rebuild-ng`. It is
also a constant source of issues and it doesn't even work correctly most
of the time.

Instead, let's calculate this in pure-Nix using
`lib.trivial.revisionWithDefault`.
---
 nixos/modules/misc/version.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 6270eb663db8..fe9a5a988500 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -100,7 +100,18 @@ in
       versionSuffix = mkOption {
         internal = true;
         type = types.str;
-        default = trivial.versionSuffix;
+        default =
+          let
+            suffix = trivial.versionSuffix;
+            rev = trivial.revisionWithDefault null;
+          in
+          if (suffix == "pre-git" || lib.hasPrefix ".git." suffix) && rev != null then
+            # 12 characters is sufficient for Linux kernel with 875k commits in
+            # 2019, it should be sufficient for us too.
+            # https://git-scm.com/book/en/v2/Git-Tools-Revision-Selection#Short-SHA-1
+            ".git.${lib.substring 0 12 rev}"
+          else
+            suffix;
         description = "The NixOS version suffix (e.g. `1160.f2d4ee1`).";
       };
 
