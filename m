From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paretosecurity: Add support for declarative linking
Date: Sun, 07 Sep 2025 10:56:41 +0000
Message-ID: <432756.c3263689421@nixpkgs.nixlore.dev>
In-Reply-To: <432756@nixpkgs.nixlore.dev>
References: <432756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432756#issuecomment-3263689421
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm gonna go with @nikstur's suggestion. I tried going down the home-manager path, but I believe it will be more confusing to the user in the end. The reason is that pareto needs a root helper that home manager cannot start, so in every case the user has to do `services.paretosecurity.enable = true`. So the configuration for pareto is then split between system services and home-manager config. I believe it is better to keep all config in the nixos module, so users can have pareto configured in a single place, in just two lines:

```
services.paretosecurity.enable = true;
services.paretosecurity.users.zupo.inviteId = "test-invite-xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
```
