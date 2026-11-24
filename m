From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 20:38:46 +0000
Message-ID: <586729.rc4686232870@nixpkgs.nixlore.dev>
In-Reply-To: <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4686232870
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1756,6 +1790,145 @@ dry-activate: show what would be done if this configuration were activated
> [...]
> +                    } else if name == "org.freedesktop.systemd1.TransactionOrderIsCyclic" {
> +                        eprintln!("warning: Failed to {op} {scope} units: {e}\nTrying to {op} individually");
> +                        if let Some(exit_code) = exit_code {
> +                            **exit_code = 4;
> +                        }
> +                        true
> +                    } else {
> +                        false

So in this case we don't do anything and the transaction is just skipped? I'm not sure if that's the right approach.
I want to look deeper into what other errors we could get here, but my feeling is that we might want the per-unit fallback in more cases. Or at least fail with an exit code.
