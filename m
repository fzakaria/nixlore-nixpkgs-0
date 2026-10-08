From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/envfs: enabling breaks systemd.debug_shell
Date: Thu, 08 Oct 2026 20:28:43 +0000
Message-ID: <571855.c6068456218@nixpkgs.nixlore.dev>
In-Reply-To: <571855@nixpkgs.nixlore.dev>
References: <571855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571855#issuecomment-6068456218
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround:

```nix
systemd.services.debug-shell.serviceConfig.ExecStart = [
  "" # clear the previous value
  "${pkgs.bashInteractive}/bin/bash"
];
```

tried and it works.
