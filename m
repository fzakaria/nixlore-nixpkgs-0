From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bleach: mark insecure
Date: Tue, 08 Dec 2026 20:02:33 +0000
Message-ID: <599526.c7529539477@nixpkgs.nixlore.dev>
In-Reply-To: <599526@nixpkgs.nixlore.dev>
References: <599526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599526#issuecomment-7529539477
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So something like:

copy this patch
```patch
diff --git a/pkgs/development/python-modules/bleach/default.nix b/pkgs/development/python-modules/bleach/default.nix
index 24afb3317f..fd9ab9f7ff 100644
--- a/pkgs/development/python-modules/bleach/default.nix
+++ b/pkgs/development/python-modules/bleach/default.nix
@@ -25,6 +25,8 @@ buildPythonPackage (finalAttrs: {
     "tinycss2"
   ];
 
+  preBuild = " ";
+
   build-system = [ setuptools ];
 
   dependencies = [
```

```
> nom build -f ci eval.baseline --arg evalSystems '[ "x86_64-linux" ]' --out-link result-baseline
> fish_clipboard_paste | git apply -
> nom build -f ci eval.full --arg evalSystems '[ "x86_64-linux" ]' --arg baseline ./result-baseline
> cat result/changed-paths.json | jq -r '.attrdiff.changed.[]'
```
