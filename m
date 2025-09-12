From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Fri, 12 Sep 2025 17:44:57 +0000
Message-ID: <442387.rc2345029795@nixpkgs.nixlore.dev>
In-Reply-To: <442387.patch.80f12557f586@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev> <442387.patch.80f12557f586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#discussion_r2345029795
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moc/package.nix b/pkgs/by-name/mo/moc/package.nix
> @@ -147,7 +147,7 @@ stdenv.mkDerivation {
>      # Misc
>      (lib.withFeature curlSupport "curl")
>      (lib.withFeature samplerateSupport "samplerate")
> -    ("--enable-debug=" + (if withDebug then "yes" else "no"))
> +    ("--enable-debug=" + (lib.boolToYesNo withDebug))

I'd prefer using string interpolation here

```suggestion
    "--enable-debug=${lib.boolToYesNo withDebug}"
```
