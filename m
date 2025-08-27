From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Wed, 27 Aug 2025 07:09:23 +0000
Message-ID: <436857.c3227036883@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3227036883
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > https://github.com/godelized/nixpkgs/blob/133b69e23fa89f86bd7d2f6b8cfe4f4c2f5bd5b0/nixos/modules/services/networking/anubis.nix#L279-L282
> 
> I'm sorry, am I missing something? I don't quite see how that helps, because if I understand the code right, it would just strip `RuntimeDirectory` to be the part after `/run` (so before my PR, it would be `anubis`, and after my PR, it would be `anubis/${instanceName name}`. So it would still break backwards compat.

See this example:

```nix
nix-repl> cutRuntimeDirectory = bind: lib.unique (lib.map (p: lib.removePrefix "/run/" (builtins.dirOf p)) (lib.filter (lib.hasPrefix "/run") bind))

# Supports the default current use case without breaking.
nix-repl> BIND = "/run/anubis/anubis.sock"
nix-repl> METRICS_BIND = "/run/anubis/anubis-metrics.sock"
nix-repl> cutRuntimeDirectory [BIND METRICS_BIND]
[ "anubis" ]

# Supports the custom current use case without breaking.
nix-repl> BIND = "/run/anubis/my-instance.sock"
nix-repl> METRICS_BIND = "/run/anubis/my-instance-metrics.sock"
nix-repl> cutRuntimeDirectory [BIND METRICS_BIND]
[ "anubis" ]

# Supports per-instance runtime directory.
nix-repl> BIND = "/run/anubis/my-instance/anubis.sock"
nix-repl> METRICS_BIND = "/run/anubis/my-instance/metrics.sock"
nix-repl> cutRuntimeDirectory [BIND METRICS_BIND]
[ "anubis/my-instance" ]

# Ignores anything that doesn't match /run.
nix-repl> BIND = "/run/anubis/my-instance/anubis.sock" 
nix-repl> METRICS_BIND = "https://metrics-server.host/metrics:8000"
nix-repl> cutRuntimeDirectory [BIND METRICS_BIND]
[ "anubis/my-instance" ]

# Supports multiple runtime directories.
nix-repl> BIND = "/run/anubis/my-instance/anubis/anubis.sock"
nix-repl> METRICS_BIND = "/run/anubis/my-instance/anubis-metrics/metrics.sock"
nix-repl> cutRuntimeDirectory [BIND METRICS_BIND]
[
  "anubis/my-instance/anubis"
  "anubis/my-instance/anubis-metrics"
]
```

According to [systemd doc](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html) upon restart/stop the innermost directory would be removed.  
So if you have two instances, one having its `RuntimeDirectory` `anubis/my-instance` and the other `anubis/my-other-instance`, restarting one should not affect the runtime dir of the other (which is the issue we're facing).
