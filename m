From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 19 Oct 2026 07:53:23 +0000
Message-ID: <569770.rc4311468010@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.7d2433b44fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4311468010
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -59,6 +65,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
>      autoPatchelfHook
>      copyDesktopItems
> +  ]
> +  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
> +    darwin.autoSignDarwinBinariesHook

Optional: these could be switched, so we have first `isDarwin` then `isLinux` like above.
