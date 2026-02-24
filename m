From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mihomo: add an option for processes info
Date: Tue, 24 Feb 2026 04:21:54 +0000
Message-ID: <436367.rc2844412345@nixpkgs.nixlore.dev>
In-Reply-To: <436367.patch.46f22dc20ad8@nixpkgs.nixlore.dev>
References: <436367@nixpkgs.nixlore.dev> <436367.patch.46f22dc20ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436367#discussion_r2844412345
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
> @@ -10,6 +10,15 @@
> [...]
> +
> +  AmbientCapabilities = lib.concatStringsSep " " (
> +    lib.optional cfg.tunMode "CAP_NET_ADMIN"
> +    ++ lib.optionals cfg.processesInfo [
> +      "CAP_DAC_READ_SEARCH"
> +      "CAP_SYS_PTRACE"
> +    ]
> +  );

```suggestion
  AmbientCapabilities =
    lib.optional cfg.tunMode "CAP_NET_ADMIN"
    ++ lib.optionals cfg.processesInfo [
      "CAP_DAC_READ_SEARCH"
      "CAP_SYS_PTRACE"
    ];
```
