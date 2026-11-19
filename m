From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.19.1 -> 0.20.0
Date: Thu, 19 Nov 2026 18:41:17 +0000
Message-ID: <590506.rc4633391777@nixpkgs.nixlore.dev>
In-Reply-To: <590506.patch.43ef2c5ad0fb@nixpkgs.nixlore.dev>
References: <590506@nixpkgs.nixlore.dev> <590506.patch.43ef2c5ad0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590506#discussion_r4633391777
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
> @@ -15,27 +15,23 @@
> [...]
>      owner = "restic";
>      repo = "restic";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-lj2+SZFvZl/WcC4aV7yZMEYVOyDNMFeHJbUWS53usqg=";
> +    hash = "sha256-gw6lxLeuD33KGpUurYERK4AgntBHe38lmG6coQlFIR0=";
>    };
>  
>    patches = [

Entire `patches` attr can be removed in favor of

```
checkFlags = [
  # Comment here why we don't want this test
  "-skip=TestRestoreWithPermissionFailure"
];
```
