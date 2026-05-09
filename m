From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: 3.0.0 -> 3.1.0
Date: Sat, 09 May 2026 20:26:15 +0000
Message-ID: <518489.rc3213844253@nixpkgs.nixlore.dev>
In-Reply-To: <518489.patch.873efc6d1019@nixpkgs.nixlore.dev>
References: <518489@nixpkgs.nixlore.dev> <518489.patch.873efc6d1019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518489#discussion_r3213844253
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -36,16 +36,15 @@ buildNpmPackage (finalAttrs: {
> [...]
>      # install proper version and branch info
>      echo "${finalAttrs.version}-nix" > apps/draupnir/version.txt
>      echo "main" > apps/draupnir/branch.txt
>  
>      # we already set the version and branch above
> -    substituteInPlace apps/draupnir/package.json \
> -      --replace-fail " && npm run describe-version && npm run describe-branch" ""
> +    sed -i "/build:assets/d" apps/draupnir/package.json

I was about to open a PR myself, waiting for tests to run locally - seems we ended up with slightly different solution here?

```diff
     # we already set the version and branch above
-    substituteInPlace apps/draupnir/package.json \
-      --replace-fail " && npm run describe-version && npm run describe-branch" ""
+    substituteInPlace apps/draupnir/package.json --replace-fail " && npm run build:assets" ""
   '';
```

One thing I worry about with your replacement, is that it seems to leave an empty key for the `scripts` entry?
