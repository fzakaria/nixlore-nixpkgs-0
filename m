From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: avoid manual assert
Date: Sun, 20 Jul 2025 11:43:12 +0000
Message-ID: <426897.rc2217776713@nixpkgs.nixlore.dev>
In-Reply-To: <426897.patch.5a1f6683338c@nixpkgs.nixlore.dev>
References: <426897@nixpkgs.nixlore.dev> <426897.patch.5a1f6683338c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426897#discussion_r2217776713
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
> @@ -23,7 +14,7 @@ let
>        x86_64-linux = "217.4.4417";
>        i686-linux = "206.3.6386";
>      }
> -    .${stdenv.hostPlatform.system};
> +    .${stdenv.hostPlatform.system} or "";

This will lead to this error instead of the failed assert:

```
       error: Package ‘dropbox-’ in .../pkgs/applications/networking/dropbox/default.nix:130 is not available on the requested hostPlatform:
```

That's not perfect, but better than breaking CI.
