From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 2.6.3 -> 2.8.0
Date: Tue, 28 Oct 2025 23:56:30 +0000
Message-ID: <446721.rc2471383040@nixpkgs.nixlore.dev>
In-Reply-To: <446721.patch.bd25e53de06d@nixpkgs.nixlore.dev>
References: <446721@nixpkgs.nixlore.dev> <446721.patch.bd25e53de06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446721#discussion_r2471383040
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -53,282 +57,311 @@
> [...]
> +    ++ lib.optionals withLibbacktrace [ libbacktrace ]
> +    ++ lib.optionals withNetfilter [
> +      libmnl
> +      libnetfilter_acct
> +    ]
> +    ++ lib.optionals withSsl [ openssl ]
> +    ++ lib.optionals withSystemdJournal [ systemd ]
> +    ++ lib.optionals withSystemdUnits [ systemd ];

```suggestion
    ++ lib.optionals (withSystemdJournal || withSystemdUnits) [ systemd ];
```
