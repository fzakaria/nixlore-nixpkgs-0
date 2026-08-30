From: "xdguser1" <xdguser1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hypr-dynamic-cursors: 0-unstable-2026-07-21 -> 0-unstable-2026-08-06
Date: Sun, 30 Aug 2026 22:10:27 +0000
Message-ID: <558162.rc3890677084@nixpkgs.nixlore.dev>
In-Reply-To: <558162.rc3890573565@nixpkgs.nixlore.dev>
References: <558162@nixpkgs.nixlore.dev> <558162.rc3890573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558162#discussion_r3890677084
X-GitHub-Login: xdguser1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "0-unstable-2026-08-06";
>  
>    src = fetchFromGitHub {
>      owner = "VirtCode";
>      repo = "hypr-dynamic-cursors";
> -    rev = "f5ba36c7622098b53bf62ddb8ddf03b914abbdf8";
> -    hash = "sha256-HKzJtEkafkWjTx35spDp6pm1oClN7vIipJ2wwU4ocNY=";
> +    rev = "5a224284872208b5324759d535d65061043725de";

Well, I could, but I think that would create problems. v0.56.2 of hyprland doesn't contain the commits for the new sockets of commit VirtCode/hypr-dynamic-cursors@e62e326 and since `mkHyprlandPlugin` depends on nixpkgs' version of hyprland (which is on the hyprland v0.56.2 branch and not on main) as far as I know, I think that may create compile errors.

Maybe I'm wrong though, but I know I had that issue a few days ago when I made [this](https://github.com/VirtCode/hypr-dynamic-cursors/issues/164), but, again, there's a very likely chance I'm still misunderstanding the versioning in hypr-dynamic-cursors here.
