From: "justincmoy" <justincmoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init module
Date: Wed, 06 May 2026 15:24:58 +0000
Message-ID: <513768.r4237380954@nixpkgs.nixlore.dev>
In-Reply-To: <513768@nixpkgs.nixlore.dev>
References: <513768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513768#pullrequestreview-4237380954
X-GitHub-Login: justincmoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think my comments aren't saving. I'll put them in this overall comment:

Can you also add a `configFile` option and make it mutually exclusive with `settings`? `EnvironmentFile` and `DynamicUser` don't seem to play well with sops-nix: https://github.com/Mic92/sops-nix/issues/198

And then I think the assertion should be:
```
!cfg.enableUnixSocket
|| (
cfg.settings ? server.scheme
&& (cfg.settings.server.scheme == "unix_http" || cfg.settings.server.scheme == "unix_https")
);
```
