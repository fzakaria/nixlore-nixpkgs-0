From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Fri, 27 Mar 2026 03:36:59 +0000
Message-ID: <503032.rc2998799414@nixpkgs.nixlore.dev>
In-Reply-To: <503032.rc2993745180@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev> <503032.rc2993745180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2998799414
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs
> @@ -0,0 +1,127 @@
> [...]
> +    fn log(&self, record: &Record) {
> +        self.syslog.log(record);
> +        if record.level() <= Level::Warn {
> +            let _ = writeln!(io::stdout(), "{}", record.args());
> +        } else {
> +            let _ = writeln!(io::stderr(), "{}", record.args());
> +        }
> +    }

This is a behavioral change regardless though, right? With this change, we'd be logging everything to both syslog _and_ studio, whereas before there were some logs going to one, and some logs going to the other. The current behavior is really an artifact of how the old stc implementation was doing things, but AFAIK it would be nicer to not have this split, and instead log to one place. The fact that stc's output has never been structured probably means we can change it with some amount of confidence it won't break users, minus the fact that our entire VM test for this stuff is making assertions based on stc output (lol, that should change). If I were to choose one, I'd say we should log to stderr exclusively, since users can always wrap the call to stc in a systemd thing (e.g. systemd-run) to get the output into journald.
