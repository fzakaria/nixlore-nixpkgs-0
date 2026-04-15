From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: restart changed user units on switch
Date: Wed, 15 Apr 2026 13:51:32 +0000
Message-ID: <507588.rc3086964447@nixpkgs.nixlore.dev>
In-Reply-To: <507588.patch.5cc82c4922f8@nixpkgs.nixlore.dev>
References: <507588@nixpkgs.nixlore.dev> <507588.patch.5cc82c4922f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507588#discussion_r3086964447
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -925,6 +980,176 @@ fn remove_file_if_exists(p: impl AsRef<Path>) -> std::io::Result<()> {
> [...]
> +                    "RefuseManualStart",
> +                    false,
> +                ) || parse_systemd_bool(
> +                    Some(&new_unit_info),
> +                    "Unit",
> +                    "X-OnlyManualStart",
> +                    false,
> +                )) {

This was a bit weird to read at first, I feel it could be a bit more obvious to look at. Perhaps breaking them out into separate variables which are then or'd in the conditional. Just a thought.
