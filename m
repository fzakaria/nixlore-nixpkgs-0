From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] aspell: Move to by-name, refactor, add withDicts helper
Date: Sun, 21 Sep 2025 18:29:11 +0000
Message-ID: <444755.rc2366339656@nixpkgs.nixlore.dev>
In-Reply-To: <444755.rc2366062544@nixpkgs.nixlore.dev>
References: <444755@nixpkgs.nixlore.dev> <444755.rc2366062544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755#discussion_r2366339656
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -471,6 +471,7 @@ mapAliases {
>    armcord = throw "ArmCord was renamed to legcord by the upstream developers. Action is required to migrate configurations between the two applications. Please see this PR for more details: https://github.com/NixOS/nixpkgs/pull/347971"; # Added 2024-10-11
>    aseprite-unfree = aseprite; # Added 2023-08-26
>    asitop = macpm; # 'macpm' is a better-maintained downstream; keep 'asitop' for backwards-compatibility
> +  aspellWithDicts = lib.warnOnInstantiate "'aspellWithDicts' has been depreacted. Please use 'aspell.withDicts' instead" aspell.withDicts; # Added 2025-09-18

Ok. Since this is basically just for end-users I think just making it a throw is fine since it is a simple fix.
