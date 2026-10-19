From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Mon, 19 Oct 2026 22:18:26 +0000
Message-ID: <575750.rc4319445805@nixpkgs.nixlore.dev>
In-Reply-To: <575750.rc4317183732@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev> <575750.rc4317183732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#discussion_r4319445805
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6707,18 +6707,19 @@ with pkgs;
>      ;
>  
>    # If this is updated, the default zls version should also be updated to match the default zig version.
> -  zig = zig_0_16;
> +  zig = zig_0_17;

Yeah one thing I'm realizing is that bumping the default zig version is not a big a deal as I thought lol.

> The breakage errors are quite obvious that it's a Zig update since there's typically language breaking changes which break the builds.

But in general I think @Defelo's idea of removing the `zig` attribute is a good one. That way people are forced to use the version attribute, and so they won't mistakenly update their flake or npin and find their builds are breaking.

This pr is a good spot to do it too, since people using the `zig` attribute are already forced to change to a versioned attribute.
