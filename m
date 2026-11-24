From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 20:30:19 +0000
Message-ID: <586729.rc4686123321@nixpkgs.nixlore.dev>
In-Reply-To: <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4686123321
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1756,6 +1790,145 @@ dry-activate: show what would be done if this configuration were activated
> [...]
> +                .unwrap_or(false) =>
> +        {
> +            for unit in units {
> +                match op.execute(systemd, unit) {
> +                    Ok(path) => {
> +                        submitted_jobs
> +                            .borrow_mut()
> +                            .insert(path.to_owned(), Job::Stop);

This hardcodes a stop operation, but it should pass `op` instead, I think?
