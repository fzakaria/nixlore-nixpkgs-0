From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 16:31:07 +0000
Message-ID: <444470.rc2379720473@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378800827@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378800827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2379720473
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
> @@ -17,6 +17,9 @@ makeScopeWithSplicing' {
>        w32api = callPackage ./w32api { };
>        w32api-headers = callPackage ./w32api/headers.nix { };
>  
> +      newlib-cygwin = callPackage ./newlib-cygwin { };
> +      # this is here to avoid symlinks being made to cygwin1.dll in /nix/store

This is related to what I said below:

> Activating a full runnable system will likely involve copying cygwin1.dll to a consistent location (e.g. /bin/cygwin1.dll) and booting it with $PATH.

This may change once we get things up and running on windows.
