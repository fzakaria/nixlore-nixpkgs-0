From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: init at 5.5.0
Date: Tue, 23 Dec 2025 12:32:55 +0000
Message-ID: <473564.rc2643048612@nixpkgs.nixlore.dev>
In-Reply-To: <473564.patch.05159343ea28@nixpkgs.nixlore.dev>
References: <473564@nixpkgs.nixlore.dev> <473564.patch.05159343ea28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473564#discussion_r2643048612
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation (
>      plat =
>        if (stdenv.hostPlatform.isLinux && lib.versionOlder self.luaversion "5.4") then
>          "linux"
> -      else if (stdenv.hostPlatform.isLinux && lib.versionAtLeast self.luaversion "5.4") then
> +      else if (stdenv.hostPlatform.isLinux && self.luaversion == "5.4") then

note: lua 5.5 doesn't have a linux-readline target.
