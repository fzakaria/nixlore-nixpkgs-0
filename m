From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git{Minimal,SVN,Full,-doc}: move to by-name
Date: Tue, 29 Sep 2026 13:47:58 +0000
Message-ID: <567404.rc4134210704@nixpkgs.nixlore.dev>
In-Reply-To: <567404.rc4126811996@nixpkgs.nixlore.dev>
References: <567404@nixpkgs.nixlore.dev> <567404.rc4126811996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567404#discussion_r4134210704
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
> @@ -0,0 +1,15 @@
> +{
> +  git,
> +  stdenv,
> +  curl,
> +  curlMinimal,
> +}:

Yeah, I spotted this as I was making the change. I decided to take the simplest approach of not passing through overrides and leaving people to do the two-stage override you've described, but I don't have strong feelings about the approach we should take here.

I think my only reservation with the approach taken by `grub2_efi` is it hides the overrides that are available: `builtins.functionArgs` and the like will imply there are no other arguments to override. I know `callPackage` and friends relies on being able to parse those arguments, but I'm not clear on whether there's any practical impact of some available overrides being hidden.

(I did have a bit of a play with using `lib.mirrorFunctionArgs` and the like, but gave up after a few too many rounds of infinite recursion. I expect it's possible to make it work, I just wasn't managing it!)

@wmertens @kashw2 @philiptaron @zivarah do you have any opinions on how best to handle this? If not, I'll rewrite to use the approach @whispersofthedawn is suggesting.
