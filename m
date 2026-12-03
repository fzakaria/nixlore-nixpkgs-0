From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Thu, 03 Dec 2026 12:02:12 +0000
Message-ID: <586729.rc4784349315@nixpkgs.nixlore.dev>
In-Reply-To: <586729.rc4686752487@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.rc4686752487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4784349315
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1756,6 +1790,145 @@ dry-activate: show what would be done if this configuration were activated
> [...]
> +        }
> +        Err(err) if op != Job::Stop => {
> +            eprintln!("Failed to {op} {scope} units: {err}");
> +            if let Some(exit_code) = exit_code {
> +                **exit_code = 4;
> +            }
> +        }
> +        _ => {}

So the old code for stopping units was to enqueue stop jobs and then block without any special handling for errors which is also what we're doing here.

Considering that
* unbreakable cycles are fallen back to individual stop enqueue in the match arm above
* we explicitly filter out units with `!CanStop`

I'm not sure I see further cases that could break now that couldn't before.
