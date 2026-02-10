From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] symlinkJoin: use final pname and version
Date: Tue, 10 Feb 2026 22:48:34 +0000
Message-ID: <489233.patch.4ac62dfc4c54@nixpkgs.nixlore.dev>
In-Reply-To: <489233@nixpkgs.nixlore.dev>
References: <489233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489233/commits/4ac62dfc4c5485531bacff1990e43f25deb2b229
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index a8f6c34cd20a..83f387bbff57 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -587,9 +587,9 @@ rec {
       args@{
         name ?
           assert lib.assertMsg (
-            args ? pname && args ? version
+            finalAttrs ? pname && finalAttrs ? version
           ) "symlinkJoin requires either a `name` OR `pname` and `version`";
-          "${args.pname}-${args.version}",
+          "${finalAttrs.pname}-${finalAttrs.version}",
         paths,
         stripPrefix ? "",
         preferLocalBuild ? true,
