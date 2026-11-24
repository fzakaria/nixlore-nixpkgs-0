From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 22:42:14 +0000
Message-ID: <586729.rc4687533103@nixpkgs.nixlore.dev>
In-Reply-To: <586729.rc4686752487@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.rc4686752487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4687533103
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

>  I think we should also filter out units that are not loaded or not active from the list of units to stop, that would decrease the likelihood of ending up here.

That's already the case though, the filtering via LoadUnit() and CanX check is loading here, too, that's already done at the beginning of try_enqueue_many_units for each case, no?

>  And maybe also have a per-unit fallback like for starting?

I'll revisit the fallback cases given your feedback above.
