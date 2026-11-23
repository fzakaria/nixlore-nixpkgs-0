From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.macaulay2: fix homepage
Date: Mon, 23 Nov 2026 12:39:09 +0000
Message-ID: <590966.rc4665924892@nixpkgs.nixlore.dev>
In-Reply-To: <590966.rc4651832391@nixpkgs.nixlore.dev>
References: <590966@nixpkgs.nixlore.dev> <590966.rc4651832391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590966#discussion_r4665924892
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
> @@ -40,7 +40,7 @@ vimUtils.buildVimPlugin {
>    meta = {
>      inherit (macaulay2.meta) maintainers platforms;
>      description = "Syntax highlighting and key mappings to send code to a running Macaulay2 session.";
> -    homepage = "https://github.com/Macaulay2/M2/tree/stable/M2/Macaulay2/editors/vim";
> +    homepage = "https://github.com/Macaulay2/M2/tree/${src.rev}/M2/Macaulay2/editors/vim";

Isn't `rev` a little more portable?  As in, `rev` works if `tag` is provided, but `tag` doesn't work if only a `rev` is provided (if an unstable version ever has to be pinned).
