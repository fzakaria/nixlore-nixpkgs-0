From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: pURL implementation - fix checkMeta
Date: Sat, 18 Oct 2025 19:09:34 +0000
Message-ID: <453291.rc2442559796@nixpkgs.nixlore.dev>
In-Reply-To: <453291.patch.7f814e1a4436@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev> <453291.patch.7f814e1a4436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291#discussion_r2442559796
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -713,6 +713,7 @@ let
>                  }
>                ) possibleCPEPartsFuns;
>  
> +          evaluateSrc = ! isMarkedBroken attrs && ! hasUnsupportedPlatform attrs;

```suggestion
          evaluateSrc = validity.valid != "no";
```

would this make more sense here? it covers all possible scenarios - or are these scenarios too much?

https://github.com/h0nIg/nixpkgs/blob/65be3b7abcd56fc5b11b0052f63a611d884b3005/pkgs/stdenv/generic/check-meta.nix#L505-L567
