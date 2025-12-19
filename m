From: "lgehr" <lgehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: sunshine cannot launch any app
Date: Fri, 19 Dec 2025 22:14:05 +0000
Message-ID: <463989.c3676840591@nixpkgs.nixlore.dev>
In-Reply-To: <463989@nixpkgs.nixlore.dev>
References: <463989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463989#issuecomment-3676840591
X-GitHub-Login: lgehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. I found out that my `/etc/systemd/user/sunshine.service` does not have my configFile in the `ExecStart` command. According to [the definition in sunshine.nix](https://github.com/NixOS/nixpkgs/blob/7241bcbb4f099a66aafca120d37c65e8dda32717/nixos/modules/services/networking/sunshine.nix#L183) `ExecStart` should be something like `/run/wrappers/bin/sunshine /nix/store/...`. (`cfg.application.apps != []` evals to `true` in my configuration).

Could this be a problem with `escapeSystemdExecArgs`?
