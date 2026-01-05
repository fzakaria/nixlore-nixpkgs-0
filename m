From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.0.224 -> 1.1.3
Date: Mon, 05 Jan 2026 19:49:57 +0000
Message-ID: <476964.rc2662624924@nixpkgs.nixlore.dev>
In-Reply-To: <476964.rc2660004568@nixpkgs.nixlore.dev>
References: <476964@nixpkgs.nixlore.dev> <476964.rc2660004568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476964#discussion_r2662624924
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -197,6 +200,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>            $out/lib/opencode/node_modules/@opentui/$pkgName
>        fi
>      done
> +
> +    ${lib.optionalString (stdenvNoCC.hostPlatform.system != "x86_64-darwin") ''

No success. Weird thing is that when I build for `x86_64-darwin` on my `aarch64-darwin` machine I have no issues. I'll just skip the completions on `x86_64-darwin` for now.
