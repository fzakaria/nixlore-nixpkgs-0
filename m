From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: fix build with GCC 16
Date: Mon, 05 Oct 2026 18:29:32 +0000
Message-ID: <570294.rc4187390970@nixpkgs.nixlore.dev>
In-Reply-To: <570294.rc4184629052@nixpkgs.nixlore.dev>
References: <570294@nixpkgs.nixlore.dev> <570294.rc4184629052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570294#discussion_r4187390970
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-sws-extension/linux.nix b/pkgs/by-name/re/reaper-sws-extension/linux.nix
> @@ -36,4 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ gtk3 ];
>  
> +  # remove after a release with https://github.com/reaper-oss/sws/commit/1eac4cba4d3f6f845c82689949f9afdfb5f35d25 lands
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu++17";

Oh I didn't realize there was a better way, can do!
