From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: harden user-unit migration second pass
Date: Sun, 17 May 2026 18:53:43 +0000
Message-ID: <517768.rc3255305504@nixpkgs.nixlore.dev>
In-Reply-To: <517768.patch.663a59e0b6d7@nixpkgs.nixlore.dev>
References: <517768@nixpkgs.nixlore.dev> <517768.patch.663a59e0b6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517768#discussion_r3255305504
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1510,29 +1597,45 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
> [...]
> +                    // Only act if the unit is now resolved from /etc/systemd/user,
> +                    // i.e. the per-user activation removed its higher-priority copy.
> +                    // A failed FragmentPath read is treated as "leave it alone".
>                      let now_etc = unit_state
>                          .proxy
>                          .get("org.freedesktop.systemd1.Unit", "FragmentPath")
> -                        .map(|p: String| p.starts_with(fragment_prefix))
> +                        .map(|p: String| Path::new(&p).parent() == Some(fragment_dir))

@Ma27 this replaces the condition from the third commit in #521094 with an even stricter one, instead of excluding two sources, we are explicit about the one source from where units might migrate. This is why I proposed to cherry pick your two first commits from your PR, but drop the third in favour of this PR.
