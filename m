From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Thu, 26 Mar 2026 10:33:58 +0000
Message-ID: <503032.rc2993875611@nixpkgs.nixlore.dev>
In-Reply-To: <503032.rc2993848778@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev> <503032.rc2993848778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2993875611
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs
> @@ -0,0 +1,127 @@
> [...]
> +
> +pub fn init(log_level: LevelFilter) -> Result<(), SetLoggerError> {
> +    log::set_max_level(log_level);
> +    let formatter = Formatter3164 {
> +        facility: Facility::LOG_USER,
> +        hostname: None,
> +        process: "nixos".into(),
> +        pid: 0,

Not sure if this is ever actually printed somewhere currently, but seems easy enough to set the real PID.
