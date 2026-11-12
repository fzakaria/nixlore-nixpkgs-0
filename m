From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart_1_0: 1.0.0 -> 1.1.1; stalwart_1_0.webui: 2.0.0 -> 2.0.5; stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4; stalwart_1_0: rename to `stalwart_1`; stalwart_1_0.webui: rename to `stalwart_1.webui`; stalwart_1_0.spam-filter: rename to `stalwart_1.spam-filter`
Date: Thu, 12 Nov 2026 21:05:35 +0000
Message-ID: <582349.rc4556331645@nixpkgs.nixlore.dev>
In-Reply-To: <582349.rc4520175669@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev> <582349.rc4520175669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349#discussion_r4556331645
X-GitHub-Login: NickCao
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

Yeah I don't really like it.... We can takeover https://github.com/NixOS/nixpkgs/pull/576026 since there's no response from the author.
