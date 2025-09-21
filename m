From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sun, 21 Sep 2025 18:22:19 +0000
Message-ID: <444420.rc2366337094@nixpkgs.nixlore.dev>
In-Reply-To: <444420.rc2366309669@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev> <444420.rc2366309669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#discussion_r2366337094
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -62,16 +62,12 @@ The above expression is called using these arguments by default:
> [...]
>  
> -```nix
> -{
> -  libfoo = callPackage ../by-name/so/some-package/package.nix { libbar = libbar_2; };
> -}
> -```
> +This approach also has the benefit that, if the expectation of the package changes to require a different version of `libbar`, a downstream user with an override of this argument will receive an error.
> +This is comparable to a merge conflict in git: It's much better to be forced to explicitly address the conflict instead of silently keeping the override - which might lead to a different problem that is likely much harder to debug.

> So if you're unhappy with that, don't use logseq IMO.

Indeed, I no longer do

> I also don't think it's that hard to change one line of code

One line, perhaps. That's why I'm uncomfortable advertising this approach as "preferable"
