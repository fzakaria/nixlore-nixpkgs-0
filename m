From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 16:14:42 +0000
Message-ID: <487046.rc3342709994@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3342709994
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,142 @@
> [...]
> +    inherit pnpm;
> +    fetcherversion = 3;
> +    hash = lib.fakeHash;
> +  }
> +
> +  dontPnpmBuild = true;
> +  postBuild = ''
> +    pnpmBuildHook

Haven't tested this, but for `pre*` and `post*` hooks I've always seen `runHook`.
```suggestion
    runHook pnpmBuildHook
```
