From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart_1_0: 1.0.0 -> 1.1.1; stalwart_1_0.webui: 2.0.0 -> 2.0.5; stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4; stalwart_1_0: rename to `stalwart_1`; stalwart_1_0.webui: rename to `stalwart_1.webui`; stalwart_1_0.spam-filter: rename to `stalwart_1.spam-filter`
Date: Tue, 10 Nov 2026 01:56:09 +0000
Message-ID: <582349.rc4520263799@nixpkgs.nixlore.dev>
In-Reply-To: <582349.rc4520175669@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev> <582349.rc4520175669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349#discussion_r4520263799
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocksdb_11_8/package.nix b/pkgs/by-name/ro/rocksdb_11_8/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +    # can remove after #576026 merged
> +    __structuredAttrs = true;
> +    strictDeps = true;
> +    cmakeFlags =
> +      (lib.lists.filter (flag: !lib.isList flag) previousAttrs.cmakeFlags)
> +      ++ lib.optional sse42Support "-DFORCE_SSE42=1";
> +  }

nixpkgs-vet will flag `rocksdb_11_8` as new package, so `__structuredAttrs` and `strictDeps` both required.

the cmakeFlags is a temporary bandaid over existing problem introduced in: 

https://github.com/NixOS/nixpkgs/blob/e8c097c5fbb0461b0066d351b7f872b9b96327cf/pkgs/by-name/ro/rocksdb/package.nix#L76

this produces a nested array:

```
cmakeFlags = [
  "string"
  [ ... ]
];
```

then all or most of the flags passed to cmake through `cmakeFlags` get clobbered and break build.

I do it here instead of the primary rocksdb package to avoid massive rebuild.
