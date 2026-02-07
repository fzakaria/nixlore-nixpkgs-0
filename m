From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Sat, 07 Feb 2026 23:54:37 +0000
Message-ID: <461327.c3865779205@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3865779205
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a quick question. What would happen if both `environmentFile` and `environment` are defined?

They get merged together. Duplicate keys are overridden according to the behavior described [here](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=).

> I personally don't see any sensitive info in `environment` that justifies a `sops-nix` + `environmentFile` setup

There's the agent token, which is used to authenticate with the hub. It can be set using either `BESZEL_AGENT_TOKEN` (in `environmentFile`) or `BESZEL_AGENT_TOKEN_FILE` (in `environment`). With `sops-nix`, it's easier to just use the latter though.
