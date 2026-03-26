From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Thu, 26 Mar 2026 10:40:25 +0000
Message-ID: <503032.rc2993909256@nixpkgs.nixlore.dev>
In-Reply-To: <503032.rc2993745180@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev> <503032.rc2993745180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2993909256
X-GitHub-Login: raboof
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

> The logic was flipped here and stderr of child processes ended up on the stdout of nixos-rebuild-ng and vice-versa.

:facepalm: updated

> I think we can just log everything to stderr

(I'll leave that up for further discussion first, since that seems like a behavior change AFAICS)
