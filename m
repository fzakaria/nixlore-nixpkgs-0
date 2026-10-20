From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 17:55:37 +0000
Message-ID: <552820.rc4328358517@nixpkgs.nixlore.dev>
In-Reply-To: <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4328358517
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +  # Deliberately falls back rather than throwing: a throw here would also break
> +  # evaluation on unsupported platforms. See nixpkgs#542642.
> +  source = sources.${stdenv.hostPlatform.system} or sources.x86_64-linux;
> +
> +  src = fetchurl {
> +    name = "${pname}-${version}.AppImage";
> +    # api.canary.fluxer.app now 302s here; point at the final location directly.

```suggestion
```
