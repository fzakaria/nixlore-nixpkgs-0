From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Sat, 16 Aug 2025 19:27:14 +0000
Message-ID: <433400.rc2280561599@nixpkgs.nixlore.dev>
In-Reply-To: <433400.rc2279533529@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev> <433400.rc2279533529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#discussion_r2280561599
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "h2o";
> -  version = "2.3.0.20250717";
> +  version = "2.3.0.20250814";

You can find the contribution guideline here: https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning

As for your argument "others do it as well", you have to consider both sides:

```
% rg 'version = ".*\.202[3-5]\d*"' | wc -l
102
```

vs

```
% rg 'version = ".*-unstable-202[3-5]-\d\d-\d\d"' | wc -l
1185
```

(I even did the fair comparison with the same years)

---

It seems that you're not happy with the term "unstable". This has nothing to say about the quality of the software. What it means is "the version number you are looking at is unstable". Aka in your case "2.3.0" is not the same as "2.3.0", because it might be from a different commit. Upstream doesn't adjust the version number anymore, but advances its commit history. That is *by definition* unstable: The version number is not stable.
