From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sat, 02 May 2026 17:28:04 +0000
Message-ID: <510425.rc3176972300@nixpkgs.nixlore.dev>
In-Reply-To: <510425.rc3176091870@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.rc3176091870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176972300
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      lib.makeLibraryPath [
> +        libGL
> +        vulkan-loader
> +        wayland
> +      ]
> +    }" $out/bin/pandora_launcher
> +  '';
> +

Got it. Frustrating.

At the most, you could write a custom `installCheckPhase` that asserts some expected output (e.g. for `--help` and/or some other lightweight commands). Or add passthru tests if that's too heavy to do during the build (you have to remember to run those, though).

None of this is blocking, just suggestions for getting more confidence out of a "successful" build.
