From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: restart changed user units on switch
Date: Tue, 21 Apr 2026 12:08:41 +0000
Message-ID: <507588.rc3117286554@nixpkgs.nixlore.dev>
In-Reply-To: <507588.patch.5cc82c4922f8@nixpkgs.nixlore.dev>
References: <507588@nixpkgs.nixlore.dev> <507588.patch.5cc82c4922f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507588#discussion_r3117286554
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -952,16 +1204,163 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
> [...]
> +    // Plan the user unit changes before touching anything. By the time this
> +    // child runs, /etc (and /run/current-system) have already been switched to
> +    // the new configuration. The parent captured the old toplevel path before
> +    // activation and passed it to us so we can still compare old vs new.
> +    let template_unit_re = Regex::new(r"^(.*)@[^\.]*\.(.*)$")
> +        .context("Invalid regex for matching systemd template units")?;
> +    let unit_name_re = Regex::new(r"^(.*)\.[[:lower:]]*$")
> +        .context("Invalid regex for matching systemd unit names")?;

nit: I don't think it's ideal to duplicate those regexes in the source here. Maybe LazyLock or such would be worth it?

(I also just noticed that template_unit_re might technically be wrong? I believe systemd unit instance names are allowed to contain "." (period), which would cause the second group to mismatch?)
