From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-config: fix build with libkscreen 6.8
Date: Sat, 24 Oct 2026 16:14:29 +0000
Message-ID: <577875.rc4367694596@nixpkgs.nixlore.dev>
In-Reply-To: <577875.rc4365821271@nixpkgs.nixlore.dev>
References: <577875@nixpkgs.nixlore.dev> <577875.rc4365821271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577875#discussion_r4367694596
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
> @@ -37,6 +38,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-BG3+/QZkqCZp7kdaHgiruOMq506l8+9KKNq+IUgoTPw=";
>    };
>  
> +  # Remove when updating to a release containing upstream commit 8efdae2.
> +  patches = [
> +    (fetchpatch2 {
> +      name = "fix-kscreen-build.patch";
> +      url = "https://github.com/lxqt/lxqt-config/commit/8efdae223bbea13a653d66a1bca6004df77d7033.patch?full_index=1";

No, I'm wrong: https://github.com/NixOS/nixpkgs/issues/257446
