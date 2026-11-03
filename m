From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-credential-manager: 2.7.3 -> 3.0.2
Date: Tue, 03 Nov 2026 23:56:53 +0000
Message-ID: <575233.rc4461899001@nixpkgs.nixlore.dev>
In-Reply-To: <575233.patch.3580da94ce68@nixpkgs.nixlore.dev>
References: <575233@nixpkgs.nixlore.dev> <575233.patch.3580da94ce68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575233#discussion_r4461899001
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-credential-manager/package.nix b/pkgs/by-name/gi/git-credential-manager/package.nix
> @@ -9,32 +10,57 @@
> [...]
> +  withMsalBrokerSupport ? false,
>  }:
> -
> +let
> +  msalBroker =
> +    withMsalBrokerSupport
> +    # Upstream only ships the runtime for x86_64-linux and darwin
> +    && (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.isDarwin);

Make this an assert?

```
assert withMsalBrokerSupport -> stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.isDarwin;
```
