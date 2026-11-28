From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffiReal: fix loongarch64-linux build
Date: Sat, 28 Nov 2026 08:50:07 +0000
Message-ID: <594392.rc4726270863@nixpkgs.nixlore.dev>
In-Reply-To: <594392.patch.7b964c67725d@nixpkgs.nixlore.dev>
References: <594392@nixpkgs.nixlore.dev> <594392.patch.7b964c67725d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594392#discussion_r4726270863
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch b/pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch
> @@ -0,0 +1,26 @@
> [...]
> +   ffi_call_asm ((void *) alloc_base, cb.aregs, fn, closure);
> +
> +   cb.used_float = cb.used_integer = 0;
> +-  if (!return_by_ref && rvalue)
> ++  if (!return_by_ref && rvalue && cif->rtype->type != FFI_TYPE_VOID)
> +     unmarshal (&cb, cif->rtype, 0, rvalue);
> + }
> +

```suggestion

```
