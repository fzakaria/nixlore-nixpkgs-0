From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: restart changed user units on switch
Date: Tue, 21 Apr 2026 14:07:29 +0000
Message-ID: <507588.rc3118020076@nixpkgs.nixlore.dev>
In-Reply-To: <507588.rc3117206584@nixpkgs.nixlore.dev>
References: <507588@nixpkgs.nixlore.dev> <507588.rc3117206584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507588#discussion_r3118020076
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -129,6 +129,57 @@ impl From<&Action> for &'static str {
> [...]
> +    /// resume-after-interrupt. The user scope uses XDG_RUNTIME_DIR so the
> +    /// unprivileged child can write to it.
> +    fn list_dir(&self) -> PathBuf {
> +        match self {
> +            UnitScope::System => PathBuf::from("/run/nixos"),
> +            UnitScope::User => std::env::var("XDG_RUNTIME_DIR")
> +                .map(PathBuf::from)
> +                .unwrap_or_else(|_| PathBuf::from("/run/user/unknown"))

Yeah, that var is set before we fork the per-user child, so it should always be set. Replaced by a simple `expect` now.
