From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptpad: 2025.6.0 -> 2025.9.0
Date: Tue, 11 Nov 2025 03:04:11 +0000
Message-ID: <460298.rc2512678381@nixpkgs.nixlore.dev>
In-Reply-To: <460298.patch.cb5483a8061d@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev> <460298.patch.cb5483a8061d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298#discussion_r2512678381
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -127,10 +140,14 @@ buildNpmPackage {
>      owner = "cryptpad";
>      repo = "cryptpad";
>      tag = version;
> -    hash = "sha256-R8Oonrnb1tqvl1zTkWv5Xv/f8bFtUljD6X/re72IvsU=";
> +    hash = "sha256-8XScBhkJstV6TxI0eTFewwjznL5WepsvmTrKXYW6SEc=";
> +    # case-insensitive file results in different hash on darwin, rename to avoid collision

I had a second look at the second failure and while I didn't see it in npm-deps directly I found that file:
```
/nix/store/ixghij8y5f20k56qlixqfhp1rkpvdd08-cryptpad-2025.9.0/lib/node_modules/cryptpad/node_modules/chainpad/client/SHA256.js
/nix/store/ixghij8y5f20k56qlixqfhp1rkpvdd08-cryptpad-2025.9.0/lib/node_modules/cryptpad/node_modules/chainpad/client/sha256.js
```
So that'd likely need a similar rename... as well as fixing the `require(./SHA256.js)` in sha256.js to match the new path, but 1/ I'm not quite sure where to do that, 2/ I'm not sure I care enough about darwin platforms to figure out how to run this in a github action (I'm sure it's simple enough but couldn't figure it out in 5 mins)

So, meh, not quite sure what to do with this half-fix -- it doesn't hurt and will help a bit whoever works on it next, but this probably deserves a much bigger comment if no-one wants to work on it right away, and we can just mark darwin as broken until then..? cc @eljamm as follow-up of https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2490329021
