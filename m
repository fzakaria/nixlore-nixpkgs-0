From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-dl: init at 3.3.1
Date: Fri, 17 Oct 2025 20:34:57 +0000
Message-ID: <453013.rc2441186107@nixpkgs.nixlore.dev>
In-Reply-To: <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
References: <453013@nixpkgs.nixlore.dev> <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453013#discussion_r2441186107
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patreon-dl/package.nix b/pkgs/by-name/pa/patreon-dl/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  firefox,
> +  browser ?
> +    if lib.meta.availableOn stdenv.hostPlatform chromium && stdenv.hostPlatform.isLinux then
> +      "chromium"
> +    else if lib.meta.availableOn stdenv.hostPlatform firefox && stdenv.hostPlatform.isLinux then
> +      "firefox"
> +    else
> +      null, # can be null, chromium, or firefox

```suggestion
  browser ? "chromium"
```
Seems unlikely chromium isn't available anywhere people want to use this.
Also, please don't call it `browser` as there could be a package of the same name.
