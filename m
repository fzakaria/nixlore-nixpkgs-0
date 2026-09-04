From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Fri, 04 Sep 2026 13:08:48 +0000
Message-ID: <557381.c5540888969@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381#issuecomment-5540888969
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running stats diff with `pkgs.firefox` (I don't trust the CI here, since it's got `checkMeta = true`):
> 
> ```json
> {
>   "attrset": {
>     "lookups": "-0.03%",
>     "merges": "+0%",
>     "mergeCopies": null
>   },
>   "list": {
>     "concats": null
>   },
>   "parser": {
>     "expressions": "+0%"
>   },
>   "memoryBytes": {
>     "envs": "+0.09%",
>     "list": "+0.01%",
>     "sets": "+0%",
>     "symbols": "+0.01%",
>     "values": "+0.06%",
>     "total": "+0.02%"
>   },
>   "speed": {
>     "primops": "+0.2%",
>     "functionCalls": "+0.04%",
>     "thunksMade": "+0.12%",
>     "thunksAvoided": "+0.07%"
>   }
> }
> ```
> 
> I'm surprised by the fact that there's a diff at all. I guess it's caused by the places wherethe final result of `meta` _is_ forced through something like `meta.mainProgram`, and therefore we just have more attributes in the names? That's acceptable to me - just making sure this doesn't affect us anywhere else.

If you apply this does that change the numbers for you?

```patch
index 724e8b8ccac4..4abef94a27cd 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -351,7 +351,7 @@ let
     else
     # Check meta attribute types first, to make sure it is always called even when there are other issues
     # Note that this is not a full type check and functions below still need to by careful about their inputs!
-    if checkMeta && !metaType.verify attrs.meta then
+    if checkMeta /* && !metaType.verify attrs.meta */ then
       {
         reason = "unknown-meta";
         msg = "has an invalid meta attrset:${
```
