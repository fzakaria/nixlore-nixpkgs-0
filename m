From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 21:24:00 +0000
Message-ID: <586729.rc4686752487@nixpkgs.nixlore.dev>
In-Reply-To: <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4686752487
X-GitHub-Login: r-vdp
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

So if any unit fails to stop, we silently abort the whole stop transaction?
I think we should also filter out units that are not loaded or not active from the list of units to stop, that would decrease the likelihood of ending up here.
And maybe also have a per-unit fallback like for starting?
