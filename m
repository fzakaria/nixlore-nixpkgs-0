From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sun, 13 Sep 2026 16:14:56 +0000
Message-ID: <562933.rc4000118095@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#discussion_r4000118095
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -150,6 +150,10 @@ in
>      strictDeps = true;
>      __structuredAttrs = true;
>  
> +    depsBuildBuild = lib.optionals supportsLinuxDesktopTarget [

I think this was a misguided attempt to fix things and can be removed after all. `pkg-config` is added to `depsBuildBuild` in the builder to allow libsecret to be found. I'll check this.
