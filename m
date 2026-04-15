From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: restart changed user units on switch
Date: Wed, 15 Apr 2026 16:07:26 +0000
Message-ID: <507588.rc3087809108@nixpkgs.nixlore.dev>
In-Reply-To: <507588.rc3086964447@nixpkgs.nixlore.dev>
References: <507588@nixpkgs.nixlore.dev> <507588.rc3086964447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507588#discussion_r3087809108
X-GitHub-Login: r-vdp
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

This comes verbatim from the existing implementation, I just extracted it into a reusable function.
I agree that we could make it more readable, but I think that I'd prefer to not add any additional changes to this PR as it stands.
