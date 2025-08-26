From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Tue, 26 Aug 2025 06:46:51 +0000
Message-ID: <435930.rc2299959693@nixpkgs.nixlore.dev>
In-Reply-To: <435930.rc2299249114@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.rc2299249114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2299959693
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -599,7 +599,9 @@ with pkgs;
>      tests = pkgs.tests.fetchFirefoxAddon;
>    };
>  
> -  fetchNextcloudApp = callPackage ../build-support/fetchnextcloudapp { };
> +  fetchNextcloudApp = callPackage ../build-support/fetchnextcloudapp { } // {
> +    tests = pkgs.tests.fetchNextcloudApp;
> +  };

@philiptaron I need some help here.. I did it based on `fetchFirefoxAddon` and also `nix-build -A fetchFirefoxAddon.tests` will give the same error. are `fetchFirefoxAddon` tests also broken?
