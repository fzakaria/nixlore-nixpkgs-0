From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] uv: use only the system CA store
Date: Thu, 29 Oct 2026 02:54:46 +0000
Message-ID: <579622.c6486597986@nixpkgs.nixlore.dev>
In-Reply-To: <579622@nixpkgs.nixlore.dev>
References: <579622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579622#issuecomment-6486597986
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this change was backwards incompatible.
My CI logs show:
```console
> warning: Ignoring invalid `SSL_CERT_FILE`. Path does not exist: /no-cert-file.crt.
>   x Failed to build `/build/flit_core-3.12.0`
>   |-> failed to build HTTP client
>   |-> builder error
>   `-> unexpected error: No CA certificates were loaded from the system
```
