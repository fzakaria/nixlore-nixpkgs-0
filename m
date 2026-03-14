From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/misc/soft-serve: service does not have permissions to execute hooks
Date: Sat, 14 Mar 2026 21:22:51 +0000
Message-ID: <498748.c4061426763@nixpkgs.nixlore.dev>
In-Reply-To: <498748@nixpkgs.nixlore.dev>
References: <498748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498748#issuecomment-4061426763
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a bit frustrating that this behavior is not documented in the manual for `DynamicUser`. Overriding this with `ExecPaths` seems to fix it. You can add it in your config to fix it now.

```
systemd.services.soft-serve.serviceConfig.ExecPaths = "/var/lib/soft-serve";
```
