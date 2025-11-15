From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnomeExtensions: GIRepository fixes
Date: Sat, 15 Nov 2025 17:27:53 +0000
Message-ID: <461784.rc2530028007@nixpkgs.nixlore.dev>
In-Reply-To: <461784.rc2530008069@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev> <461784.rc2530008069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784#discussion_r2530028007
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/vitals_at_corecoding.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/vitals_at_corecoding.com.patch
> @@ -1,13 +1,17 @@
> [...]
> + 
> ++imports.gi.GIRepository.Repository.dup_default().prepend_search_path('@gtop_path@');
>  +
>   let GTop, hasGTop = true;
>   try {
> -     ({default: GTop} = await import('gi://GTop'));
> +-    ({default: GTop} = await import('gi://GTop'));
> ++    ({default: GTop} = await import('gi://GTop?version=2.0'));

hm it seems that this isn't needed after all, I'll drop these changes.
