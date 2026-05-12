From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] resholve: fix finalAttrs compatibility
Date: Tue, 12 May 2026 13:48:16 +0000
Message-ID: <518513.rc3226907055@nixpkgs.nixlore.dev>
In-Reply-To: <518513.rc3225721199@nixpkgs.nixlore.dev>
References: <518513@nixpkgs.nixlore.dev> <518513.rc3225721199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518513#discussion_r3226907055
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -219,54 +219,61 @@ rec {
> [...]
> -        };
> +        # not sure if we should retain or purge kludgy attrs
> +        passthru =
> +          (removeAttrs unresholved.passthru [
> +            "pname"
> +            "postResholve"
> +            "solutions"
> +          ])

Put it there mostly to see if it would come up. I was on the fence, but my case for removing it was to keep anything external from depending on a known kludge, but your comment cuts right through that silly idea by reminding me that they'd still be able to depend on it through the unresholved passthru if they were determined :)

 No longer stripping them and dropped the comment.
