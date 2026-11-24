From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: fix update blocking on Darwin
Date: Tue, 24 Nov 2026 13:38:57 +0000
Message-ID: <583412.rc4680784346@nixpkgs.nixlore.dev>
In-Reply-To: <583412.patch.81dc1852b7ef@nixpkgs.nixlore.dev>
References: <583412@nixpkgs.nixlore.dev> <583412.patch.81dc1852b7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583412#discussion_r4680784346
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
> @@ -90,17 +92,67 @@ let
> [...]
>  
>    disableBreakingUpdates =
> +    let
> +      manifest = { url, hash }: {
> +        full = {
> +          inherit url;
> +          host_version = hostVersion.version;
> +          package_sha256 = builtins.convertHash {

Lix has rejected implementing `builtins.convertHash`. This doesn't seem to be explicitly documented anywhere, but my understanding (per ex. https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179438056) is that all Nix and Lix versions still packaged are considered supported by Nixpkgs.
