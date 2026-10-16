From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Fri, 16 Oct 2026 03:08:22 +0000
Message-ID: <574229.rc4290463379@nixpkgs.nixlore.dev>
In-Reply-To: <574229.rc4289930053@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.rc4289930053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4290463379
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dnscache.nix b/nixos/tests/dnscache.nix
> @@ -0,0 +1,35 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("tinydns.service")
> +    machine.wait_for_unit("dnscache.service")
> +    machine.wait_until_succeeds("DNSCACHEIP=127.0.0.1 dnsqr a www.example.com | grep -F 1.2.3.4")

Can't use `dnsq`, since `127.0.0.1` is `dnscache`, it doesn't respond to non-recursive requests.
