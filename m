From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 20:39:21 +0000
Message-ID: <456439.rc2470976779@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2470976779
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -496,7 +496,7 @@ mapAliases {
>    nose_progressive = throw "nose_progressive has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2023-02-21
>    nose-timer = throw "nose-timer has been removed as it depends on the abandoned nose test framework"; # added 2024-07-27
>    nose-warnings-filters = throw "nose-warnings-filters has been removed as it has been unmaintained since 2016"; # added 2024-07-27
> -  nose_warnings_filters = nose-warnings-filters; # added 2024-01-07
> +  nose_warnings_filters = throw "nose_warning_filters has been renamed to nose-warning-filters" nose-warnings-filters; # added 2024-01-07

Again two arguments to throw, doesn't make sense. Also just copy the previous error message from the line above - it was showing this before the change anyway.
