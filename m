From: "iciclejj" <iciclejj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scran: init at 0.8.1
Date: Tue, 28 Apr 2026 23:32:21 +0000
Message-ID: <511155.rc3157817889@nixpkgs.nixlore.dev>
In-Reply-To: <511155.rc3157567149@nixpkgs.nixlore.dev>
References: <511155@nixpkgs.nixlore.dev> <511155.rc3157567149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511155#discussion_r3157817889
X-GitHub-Login: iciclejj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scran/package.nix b/pkgs/by-name/sc/scran/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    pkg-config
> +    copyDesktopItems
> +  ];
> +
> +  buildInputs = [
> +    wayland-scanner
> +    wayland-protocols
> +    wayland

I was thinking the same, but for some reason pkg-config doesn't find wayland-scanner if it's not placed in buildInputs, unless unsetting `strictDeps`.

But yes, the wayland-scanner binary is not a runtime requirement. I'm not sure what the appropriate thing to do is here.
