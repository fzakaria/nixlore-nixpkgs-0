From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] requireFile: Improve assertion messages
Date: Mon, 09 Feb 2026 19:17:50 +0000
Message-ID: <488830.patch.730110d739bf@nixpkgs.nixlore.dev>
In-Reply-To: <488830@nixpkgs.nixlore.dev>
References: <488830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488830/commits/730110d739bf88236b94c4730856f76b5fb4b80d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index e85bac2e24ef..740f1a92e379 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -932,9 +932,15 @@ rec {
         message ? null,
         hashMode ? "flat",
       }:
-      assert (message != null) || (url != null);
-      assert (sha256 != null) || (sha1 != null) || (hash != null);
-      assert (name != null) || (url != null);
+      assert lib.assertMsg (
+        (message != null) || (url != null)
+      ) "to help end-users, either `message` or `url` must be set so they can find the required file";
+      assert lib.assertMsg (
+        (sha256 != null) || (sha1 != null) || (hash != null)
+      ) "a hash must be provided to the derivatoin";
+      assert lib.assertMsg (
+        (name != null) || (url != null)
+      ) "the derivation must have a name or a url provided";
       let
         msg =
           if message != null then
