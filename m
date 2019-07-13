From: "Hamish Mackenzie" <Hamish.K.Mackenzie@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] types: Fix path.check for cleanSourceWith output
Date: Sat, 13 Jul 2019 02:29:00 +0000
Message-ID: <64691.patch.536bbbfbeeab@nixpkgs.nixlore.dev>
In-Reply-To: <64691@nixpkgs.nixlore.dev>
References: <64691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64691/commits/536bbbfbeeabc29e28770ef218a02c909bb12fec
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advantage of `cleanSourceWith` is that it composes without copying intermediate output to the store.  Currently using `path.check` breaks this.  Consider:

```nix
let cleanedSource1 = cleanSourceWith { src = ./.; filter = filter1; };
in
  assert (path.check cleanedSource1);
  cleanSourceWith { src = cleanedSource1; filter = filter2; }
```

Currently this will copy all the files that pass filter1 to the store in order to check that the resulting path starts with "/".

Luckily `cleanSourceWith` exposes a `origSrc` property that we can check.
---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index b225119299da..45bb6968e98d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -242,7 +242,7 @@ rec {
     path = mkOptionType {
       name = "path";
       # Hacky: there is no ‘isPath’ primop.
-      check = x: builtins.substring 0 1 (toString x) == "/";
+      check = x: builtins.substring 0 1 (toString (x.origSrc or x)) == "/";
       merge = mergeOneOption;
     };
 
