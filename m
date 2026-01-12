From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pkgs/build-support/writers: distinguish the wrapper in bin writers
Date: Mon, 12 Jan 2026 18:29:45 +0000
Message-ID: <479442.patch.a9b42679e7fb@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442/commits/a9b42679e7fbdec155df2ab37fd0167df6b3bb7f
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper would have the same name as the actual thing to be
built, which was confusing.
---
 pkgs/build-support/writers/scripts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index e9e0aacc5897..f5566680ef8d 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -254,7 +254,7 @@ rec {
       # The inner derivation which creates the executable under $out/bin (never at $out directly)
       # This is required in order to support wrapping, as wrapped programs consist of at least two files: the executable and the wrapper.
       inner =
-        pkgs.runCommandLocal name
+        pkgs.runCommandLocal "${name}-makeBinWriter-wrapper"
           (
             {
               inherit makeWrapperArgs;
