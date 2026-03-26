From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Thu, 26 Mar 2026 10:10:17 +0000
Message-ID: <503032.rc2993745180@nixpkgs.nixlore.dev>
In-Reply-To: <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev> <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2993745180
X-GitHub-Login: r-vdp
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

```suggestion
    fn log(&self, record: &Record) {
        self.syslog.log(record);
        let _ = writeln!(io::stderr(), "{}", record.args());
    }
```

The logic was flipped here and stderr of child processes ended up on the stdout of nixos-rebuild-ng and vice-versa.

I think we can just log everything to stderr, and nixos-rebuild-ng should probably pass `stdout=sys.stderr` when invoking s-t-c to avoid stdout accidentally getting polluted (nixos-rebuild-ng should return only the store path of the new generation on stdout), but that's a separate issue (cc: @thiagokokada).

I think for s-t-c, we can just log all issues to stderr, since none of them are supposed to be processed by the calling process, they are purely logging.
