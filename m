From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 22:41:23 +0000
Message-ID: <586729.rc4687525182@nixpkgs.nixlore.dev>
In-Reply-To: <586729.rc4686123321@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.rc4686123321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4687525182
X-GitHub-Login: Ma27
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

Gah, this is a leftover from the first pass and was sufficient to pass an upgrade test from 261 to 262 :facepalm: 

Which makes me wonder what the cheapest way is to add this as testcase...
