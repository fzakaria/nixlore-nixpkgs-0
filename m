From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Fri, 23 Jan 2026 23:41:13 +0000
Message-ID: <482695.rc2723190110@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2722964589@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2722964589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2723190110
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/pinnacle --prefix PATH ":" ${
> +      lib.makeBinPath [
> +        rustc
> +        cargo
> +        finalAttrs.passthru.luaEnv
> +        xwayland

the compositor needs to start a config script of one kind or another. the two options for those scripts are lua and rust. if you don't use home-manager, the approach recommended in the upstream docs is to use `cargo run` to launch the config binary. so I've included the bare minimum to be able to do that.
