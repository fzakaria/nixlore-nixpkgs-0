From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Thu, 26 Mar 2026 10:13:19 +0000
Message-ID: <503032.rc2993765101@nixpkgs.nixlore.dev>
In-Reply-To: <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev> <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2993765101
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs
> @@ -0,0 +1,127 @@
> [...]
> +        process: "nixos".into(),
> +        pid: 0,
> +    };
> +    let syslog_logger = syslog::unix(formatter).expect("nope");
> +    let resilient_logger = ResilientLogger {
> +      syslog: BasicLogger::new(syslog_logger)
> +    };
> +    log::set_boxed_logger(Box::new(resilient_logger))?;

```suggestion
    log::set_boxed_logger(Box::new(resilient_logger)).context("failed to set logger")?;
```
