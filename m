From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level/impure*: use XDG_CONFIG_HOME instead of ~/.config
Date: Tue, 04 Nov 2025 16:31:11 +0000
Message-ID: <458378.rc2491215014@nixpkgs.nixlore.dev>
In-Reply-To: <458378.patch.5715af09ad9f@nixpkgs.nixlore.dev>
References: <458378@nixpkgs.nixlore.dev> <458378.patch.5715af09ad9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458378#discussion_r2491215014
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure-overlays.nix b/pkgs/top-level/impure-overlays.nix
> @@ -11,11 +11,12 @@ let
>      in
>      if res.success then res.value else def;
>    homeDir = builtins.getEnv "HOME";
> +  xdgConfigHome = try (builtins.getEnv "XDG_CONFIG_HOME") homeDir + "/.config";

turns out unset vars don't make getEnv fail. will push a fix in a mo
