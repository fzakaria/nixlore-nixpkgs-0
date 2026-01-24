From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Sat, 24 Jan 2026 18:19:24 +0000
Message-ID: <476301.rc2724464207@nixpkgs.nixlore.dev>
In-Reply-To: <476301.rc2658074252@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev> <476301.rc2658074252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2724464207
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -91,7 +91,18 @@ lib.init bootStages
>        inherit config;
>        overlays = overlays ++ crossOverlays;
>        selfBuild = false;
> -      inherit stdenvNoCC;
> +      # we don't want this in stdenv
> +      stdenvNoCC = stdenvNoCC.override (old: {

Just to be clear, the script I was talking about is cygwin-dll-link.  It's currently included in every stdenv derivation via make-derivation.nix.  It doesn't work at all without $OBJDUMP, and the consequence is that any .exe or symlink to an .exe in the outputs will be broken.  `{bintools,cc}-wrapper` are the ones I know for sure are broken, but I think there are likely others, and I think it's better if this works across all stdenvs.

That's more or less what I was trying to get across above, so maybe I'm still not understanding your question.

Also, possibly unrelated, but it just occurred to me that this comment:

>       # we don't want this in stdenv

might be a little confusing.  This is just saying that we don't want to do this same hack in `stdenv` because it always has $OBJDUMP.

I do think this is pretty hacky.  It would be great if cygwin-dll-link was nicely self contained, but I'm not quite sure how to pull that off.

> long-term I think we could use something simpler than objdump for this:

By this I meant it would be nice to have a really simple tool to read the dependencies of a PE without having to grep.
