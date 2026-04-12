From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fetchfossil: do not use nobody
Date: Sun, 12 Apr 2026 21:48:49 +0000
Message-ID: <509391.patch.b8b939cdcca1@nixpkgs.nixlore.dev>
In-Reply-To: <509391@nixpkgs.nixlore.dev>
References: <509391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509391/commits/b8b939cdcca154895f718f65c33d9abfa1add3a4
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the admin to the current user instead of nobody.

Note: this doesn't seem to affect the output hash.
---
 pkgs/build-support/fetchfossil/builder.sh          | 2 +-
 pkgs/build-support/fetchfossil/nix-prefetch-fossil | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchfossil/builder.sh b/pkgs/build-support/fetchfossil/builder.sh
index 43462834b19e..0b66a129c3d8 100644
--- a/pkgs/build-support/fetchfossil/builder.sh
+++ b/pkgs/build-support/fetchfossil/builder.sh
@@ -6,7 +6,7 @@ echo "Cloning Fossil $url [$rev] into $out"
 export HOME=$(pwd)
 
 # We must explicitly set the admin user for the clone to something reasonable.
-fossil clone -A nobody "$url" fossil-clone.fossil
+fossil clone -A $(whoami) "$url" fossil-clone.fossil
 
 mkdir fossil-clone
 WORKDIR=$(pwd)
diff --git a/pkgs/build-support/fetchfossil/nix-prefetch-fossil b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
index 0e1ce4d9c060..32762f86425f 100755
--- a/pkgs/build-support/fetchfossil/nix-prefetch-fossil
+++ b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
@@ -77,7 +77,7 @@ export HOME="$tmpPath"
 echo "Fetching Fossil repository $url at revision $rev..." >&2
 
 # Clone the repository
-fossil clone -A nobody "$url" "$tmpPath/fossil-clone.fossil" >&2
+fossil clone -A $(whoami) "$url" "$tmpPath/fossil-clone.fossil" >&2
 
 # Create directory for checkout
 checkoutDir="$tmpPath/checkout"
