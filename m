From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 20:46:50 +0000
Message-ID: <434360.rc2281015699@nixpkgs.nixlore.dev>
In-Reply-To: <434360.patch.0f4642c7961d@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.patch.0f4642c7961d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2281015699
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchradicle/default.nix b/pkgs/build-support/fetchradicle/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev ? null,
> +    tag ? null,
> +    seed ? "https://seed.radicle.xyz",
> +    ...
> +  }@args:
> +
> +  assert lib.assertMsg (
> +    (tag != null) != (rev != null)

```suggestion
    lib.xor (tag != null) (rev != null)
```

Easier for me to read, and also quite common, see https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20lib.xor&type=code
