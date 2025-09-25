From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:29:18 +0000
Message-ID: <444470.rc2378775826@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378775826
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/w32api/headers.nix b/pkgs/os-specific/cygwin/w32api/headers.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "w32api-headers";
> +
> +  inherit (windows.mingw_w64_headers)
> +    version
> +    src
> +    ;
> +
> +  configureFlags = [ (lib.enableFeature true "w32api") ];

This is the only difference between the two, right?  Maybe it would be nicer to expose an overridable input on mingw_w64_headers to change just this?
