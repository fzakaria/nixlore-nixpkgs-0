From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 12:56:23 +0000
Message-ID: <456439.rc2469479869@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2469479869
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -260,8 +259,6 @@ mapAliases {
>    nitpick = throw "'nitpick' has been removed because it was unmaintained upstream since 2017 and using python2"; # added 2025-08-25
>    ninja-python = throw "'ninja-python' has been renamed to/replaced by 'ninja'" ninja; # Converted to throw 2025-10-28
>    nixpkgs = throw "nixpkgs has been removed as its dependency pythonix was removed"; # added 2025-07-24
> -  nose-warnings-filters = throw "nose-warnings-filters has been removed as it has been unmaintained since 2016"; # added 2024-07-27
> -  nose_warnings_filters = nose-warnings-filters; # added 2024-01-07

This should be "flattened" before, aka copy the `throw` from the other attribute in here - then automation will do it, too.
