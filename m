From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] nixos/profiles/minimal/bootable: init
Date: Wed, 08 Apr 2026 07:49:03 +0000
Message-ID: <507740.rc3049894004@nixpkgs.nixlore.dev>
In-Reply-To: <507740.rc3049823695@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev> <507740.rc3049823695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740#discussion_r3049894004
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
> @@ -81,8 +82,6 @@ in
>  
>      environment.sessionVariables.TZDIR = "/etc/zoneinfo";
>  
> -    services.geoclue2.enable = lib.mkIf (lcfg.provider == "geoclue2") true;

I think it will help the discussion if we keep it in one place: The PR that would upstream said change. The commit you are commenting on is only included here, because the one commit that should eventually be merged in this PR would not make sense without all that context. So https://github.com/NixOS/nixpkgs/pull/507695 would be the best place IMO.

To quickly answer: Yes, it *might* be ideal to move it. But that's a) a change that's orthogonal to the issue at hand and b) something that might carry more specific context per change than visible at first glance.

So the approach here is to keep mass-changes as mechanical and boring as possible in order to enable wide-reaching changes. Moving it could still be discussed separately, but doing all of the required changes in the same form streamlines reviews and such.
