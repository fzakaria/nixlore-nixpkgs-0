From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: enable strictDeps, structuredAttrs, use tag
Date: Fri, 04 Sep 2026 13:59:32 +0000
Message-ID: <559898.rc3934726599@nixpkgs.nixlore.dev>
In-Reply-To: <559898.patch.e3e0a1653639@nixpkgs.nixlore.dev>
References: <559898@nixpkgs.nixlore.dev> <559898.patch.e3e0a1653639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559898#discussion_r3934726599
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hw/hwdata/package.nix b/pkgs/by-name/hw/hwdata/package.nix
> @@ -11,12 +11,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      hash = "sha256-Y2iBWSOYPCliGsy1rMBBsCT9imzGpgEWJgJHebN/jUA=";
>    };
>  
> +  strictDeps = true;
> +
>    doCheck = false; # this does build machine-specific checks (e.g. enumerates PCI bus)
>  
> +  __structuredAttrs = true;

Move structuredAttrs and strictDeps to the top? Just below pname and version? Not sure if that's the correct convention but I have seen it this way.
