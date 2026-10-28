From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gatus: drop CAP_NET_RAW, which ICMP checks don't use
Date: Wed, 28 Oct 2026 12:49:08 +0000
Message-ID: <579580.c6469401079@nixpkgs.nixlore.dev>
In-Reply-To: <579580@nixpkgs.nixlore.dev>
References: <579580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579580#issuecomment-6469401079
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change makes sense to me, though there is a new deprecation warning in your code:
> 
> ```
> subtest: ICMP checks work without CAP_NET_RAW
> ??? Warning (UserWarning): retry(): The 'timeout_seconds' argument is deprecated. Use 'timeout' instead.
>     File "/nix/store/nayp9npmgfxnqspz8a27fxin8v32dqbp-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 179
> ```

Thanks, switched to `timeout=dt.timedelta(seconds=60)`.
