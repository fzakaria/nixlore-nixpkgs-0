From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 13:27:03 +0000
Message-ID: <435514.rc2291065393@nixpkgs.nixlore.dev>
In-Reply-To: <435514.patch.1535d4e5048a@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.patch.1535d4e5048a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291065393
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15398,11 +15398,6 @@ with pkgs;
>  
>    libjack2 = jack2.override { prefix = "lib"; };
>  
> -  jack-example-tools = callPackage ../misc/jackaudio/tools.nix {
> -    libopus = libopus.override { withCustomModes = true; };

Even though this is the default, we should not lose that information - jack-example-tools required libopus *with* customModes. There are a few other cases in-tree that do that explicitly as well, for example chrome and edge etc.

So I think we should keep that override in `package.nix` explicitly.
