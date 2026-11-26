From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 00:03:38 +0000
Message-ID: <540082.c7178350639@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7178350639
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/b10903b7044d6f15d131afd736a81baa22eb8366..10c7a90b514dff7bfd194549b0cfa29ccf0283bf fixes systemd unit transit to `failed` state after `systemctl stop` as its `ExecStart=` process exit with code 130: https://github.com/freqtrade/freqtrade/blob/f3ec9796fbfa333625be451fd8c03e0dad8869b7/freqtrade/main.py#L66 following https://unix.stackexchange.com/q/386836/555034 when it caught [`KeyboardInterrupt`](https://docs.python.org/3/builtins/exceptions.html#KeyboardInterrupt) that should be thrown with `SIGINT`.

IDK why would `systemctl stop` with the default value of systemd option [`KillSignal=SIGTERM`](https://www.freedesktop.org/software/systemd/man/latest/systemd.kill.html#KillSignal=) result in python exception `KeyboardInterrupt`.
