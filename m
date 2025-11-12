From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxmatcheq-lv2: mark as linux-only
Date: Wed, 12 Nov 2025 15:16:36 +0000
Message-ID: <460919.rc2518718688@nixpkgs.nixlore.dev>
In-Reply-To: <460919.rc2518385256@nixpkgs.nixlore.dev>
References: <460919@nixpkgs.nixlore.dev> <460919.rc2518385256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460919#discussion_r2518718688
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
> @@ -43,5 +43,6 @@ buildStdenv.mkDerivation (finalAttrs: {
>      description = "Matching Equalizer to apply EQ curve from one source to another source";
>      maintainers = with lib.maintainers; [ magnetophon ];
>      license = lib.licenses.gpl3;
> +    broken = stdenv.hostPlatform.isDarwin;

> See examples with: git grep -B3 'broken = stdenv.hostPlatform.isDarwin'.

A lot of the examples quote the actual error, is that what you want me to do?
```
./dsp/matcheq.cc:1270:6: error: argument to 'section' attribute is not valid for this target: mach-o section specifier requires a segment and section separated by a comma
 1270 | void __rt_func Dsp::compute_static(int count, FAUSTFLOAT *input0, FAUSTFLOAT *output0, PluginLV2 *p)
 ```

> Yes, but a better comment would be a link to an upstream issue, since this used to build on Darwin.

I would not be confident to make an upstream issue, since I do not understand the error and I don't have a mac.

> The errors look like upstream is making lots of hidden assumptions about the build platfrom.

Could you spell it out for me?
Which assumptions is it making?
How can you tell?
