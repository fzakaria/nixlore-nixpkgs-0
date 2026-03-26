From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Thu, 26 Mar 2026 10:27:05 +0000
Message-ID: <503032.rc2993838079@nixpkgs.nixlore.dev>
In-Reply-To: <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev> <503032.patch.03052ec0e5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#discussion_r2993838079
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/resilient_logger.rs
> @@ -0,0 +1,127 @@
> [...]
> +        } else {
> +            let _ = writeln!(io::stderr(), "{}", record.args());
> +        }
> +    }
> +    fn flush(&self) {
> +        // Intentionally ignore errors here
> +        let _ = io::stdout().flush();
> +        let _ = io::stderr().flush();

```suggestion
        // Intentionally ignore errors here
        self.syslog.flush();
        let _ = io::stdout().flush();
        let _ = io::stderr().flush();
```
