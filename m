From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdotool: add missing meta; add updateScript
Date: Tue, 27 Oct 2026 14:04:54 +0000
Message-ID: <579667.rc4389634259@nixpkgs.nixlore.dev>
In-Reply-To: <579667.patch.7e0b25b8dab7@nixpkgs.nixlore.dev>
References: <579667@nixpkgs.nixlore.dev> <579667.patch.7e0b25b8dab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579667#discussion_r4389634259
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdotool/package.nix b/pkgs/by-name/kd/kdotool/package.nix
> @@ -23,10 +23,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    meta = {
>      description = "xdotool clone for KDE Wayland";
>      homepage = "https://github.com/jinliu/kdotool";
> +    changelog = "https://github.com/jinliu/kdotool/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ kotatsuyaki ];
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    platforms = lib.platforms.linux;

I assume no one is trying to run this on Darwin. Happy to change it if I'm missing something
