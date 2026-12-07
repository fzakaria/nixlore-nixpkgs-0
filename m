From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] fetchgit: warn against implicit leaveDotGit == true when postCheckout is non-empty
Date: Mon, 07 Dec 2026 02:03:27 +0000
Message-ID: <598553.patch.2a68282e91c4@nixpkgs.nixlore.dev>
In-Reply-To: <598553@nixpkgs.nixlore.dev>
References: <598553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598553/commits/2a68282e91c48c859055f96a9d711d04cdea83a2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 16e22b3e9e67..cb5243496138 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -203,7 +203,25 @@ lib.makeOverridable (
             rootDir
             gitConfigFile
             ;
-          leaveDotGit = if leaveDotGit != null then leaveDotGit else deepClone || fetchTags;
+          leaveDotGit =
+            if leaveDotGit != null then
+              leaveDotGit
+            else if deepClone || fetchTags then
+              # For historical reasons (before the introduction of `postCheckout`),
+              # leaveDotGit defaults to `deepClone || fetchTags` if not explicitly specified.
+              if postCheckout != "" then
+                lib.warn ''
+                  ${name} ${url}@${(lib.revOrTag rev tag)}:
+                  `leaveDotGit`'s default value may become `false` when `postCheckout` isn't empty in future releases.
+                  The current default value is `deepClone || fetchTags`.
+                  Specify leaveDotGit explicitly to remediate this warning:
+                  * `leaveDotGit = false` for the future behaviour (more reproducible).
+                  * `leaveDotGit = true` for the legacy behaviour.
+                '' true
+              else
+                true
+            else
+              false;
           nonConeMode = lib.defaultTo (finalAttrs.rootDir != "") nonConeMode;
           inherit tag;
           revCustom = rev;
