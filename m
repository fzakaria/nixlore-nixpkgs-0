From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kronosnet: Override .gitarchivever after fetch
Date: Sun, 29 Nov 2026 23:58:02 +0000
Message-ID: <595301.patch.4b19ca135ccf@nixpkgs.nixlore.dev>
In-Reply-To: <595301@nixpkgs.nixlore.dev>
References: <595301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595301/commits/4b19ca135ccff0f19a97bb4c04e41602dc794e3a
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kronosnet sets `.gitarchivever export-subst` in its `.gitattributes`,
which means that our `fetchFromGitHub` hash changes when they add or
remove tags from a commit.

They removed `stable1-proposed` and `stable1` from `6b8ad8` (the v1.28
release commit), causing a FOD hash mismatch on that older version. For
reproducibility, overwrite `.gitarchivever` with the tag we used to fetch
it.
---
 pkgs/by-name/kr/kronosnet/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/kronosnet/package.nix b/pkgs/by-name/kr/kronosnet/package.nix
index 894f45243e50..ab3e913e27fe 100644
--- a/pkgs/by-name/kr/kronosnet/package.nix
+++ b/pkgs/by-name/kr/kronosnet/package.nix
@@ -27,7 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "kronosnet";
     repo = "kronosnet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mLpHV54BqYmWNjkoNt2v/lu/QfMwkHeMgMUCDEGeUPI=";
+    # Upstream uses `export-subst` to inject the ref names into
+    # `.gitarchivever`, and were previously observed removing published tags.
+    # We write our own .gitarchivever so that FODs remain stable.
+    postFetch = ''
+      echo "ref names: (tag: v${finalAttrs.version})" > "$out/.gitarchivever"
+    '';
+    hash = "sha256-lo+zM6qS+0m3Umtu3MY2hKk5kXkeEioG7fMDa6hpUog=";
   };
 
   nativeBuildInputs = [
