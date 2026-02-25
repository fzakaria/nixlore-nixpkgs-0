From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: fix interactive cli missing stty
Date: Wed, 25 Feb 2026 22:23:31 +0000
Message-ID: <494109.c3962471128@nixpkgs.nixlore.dev>
In-Reply-To: <494109@nixpkgs.nixlore.dev>
References: <494109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494109#issuecomment-3962471128
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am super sorry about this. I will send a follow up.

--

Ryan Lahfa

Le mer. 25 févr. 2026, 23:20, Emily ***@***.***> a écrit :

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/by-name/op/openbao/package.nix
> <https://github.com/NixOS/nixpkgs/pull/494109#discussion_r2855795237>:
>
> > @@ -38,6 +39,15 @@ buildGoModule (finalAttrs: {
>      "-X github.com/openbao/openbao/version.buildDate=1970-01-01T00:00:00Z"
>    ];
>
> +  patches = [
> +    # Fixes interactive CLI usage that needs stty https://github.com/openbao/openbao/pull/2535
> +    (fetchpatch2 {
> +      name = "pr2535-fix-interactive-cli.patch";
> +      url = "https://github.com/openbao/openbao/commit/e3fec111e3f6fd543c79c08f46d2256cd93f78e7.patch";
>
> Because this is using fetchpatch2 instead of fetchpatch, this should have
> had ?full_index=1 as explained in #257446
> <https://github.com/NixOS/nixpkgs/issues/257446>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/494109#pullrequestreview-3857305159>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRHWNBUJGTUAAFKVAU34NYN2BAVCNFSM6AAAAACV7THSCSVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZTQNJXGMYDKMJVHE>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
