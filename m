From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] requireFile: allow substitutes
Date: Mon, 03 Nov 2025 01:40:36 +0000
Message-ID: <457960.patch.bf2a1cb3ae20@nixpkgs.nixlore.dev>
In-Reply-To: <457960@nixpkgs.nixlore.dev>
References: <457960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457960/commits/bf2a1cb3ae20494bf4d8735b817fa366edd371e6
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in f194659ddbac889755737e7e2dc09b0bb821396a with the explanation "The requireFile
call was being substituted from the binary cache. We do not want this to happen"

As far as I can tell, no one has thought about this since. Preventing it here makes no sense:

- Anyone can "get around" this by doing `.overrideAttrs { allowSubstitutes = true; }`, and

- I *want* to cache requireFile derivations in my nixcache, and to do so I have to apply the above fix. I doubt I'm the only one.
---
 pkgs/build-support/trivial-builders/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 620efd0cfad2..7be896ddc4be 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -958,7 +958,6 @@ rec {
       outputHashAlgo = hashAlgo_;
       outputHash = hash_;
       preferLocalBuild = true;
-      allowSubstitutes = false;
       builder = writeScript "restrict-message" ''
         source ${stdenvNoCC}/setup
         cat <<_EOF_
