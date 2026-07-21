From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib.makeScopeWithSplicing': make otherSplices optional
Date: Tue, 21 Jul 2026 13:50:10 +0000
Message-ID: <544225.patch.5eb60d94f053@nixpkgs.nixlore.dev>
In-Reply-To: <544225@nixpkgs.nixlore.dev>
References: <544225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544225/commits/5eb60d94f053e91fcda1a38ca8c2c3be3dd61f24
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 5fa7a0a863ac..3f9f94776263 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -717,7 +717,14 @@ rec {
       isNewScopeSpliced = removeAttrs (newScope.__spliced or { }) [ "hostTarget" ] != { };
     in
     {
-      otherSplices,
+      otherSplices ? {
+        selfBuildBuild = { };
+        selfBuildHost = { };
+        selfBuildTarget = { };
+        selfHostHost = { };
+        selfHostTarget = { };
+        selfTargetTarget = { };
+      },
       # Attrs from `self` which won't be spliced.
       # Avoid using keep, it's only used for a python hook workaround, added in PR #104201.
       # ex: `keep = (self: { inherit (self) aAttr; })`
