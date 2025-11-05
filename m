From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Wed, 05 Nov 2025 13:44:11 +0000
Message-ID: <458599.rc2494570263@nixpkgs.nixlore.dev>
In-Reply-To: <458599.rc2494089541@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev> <458599.rc2494089541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#discussion_r2494570263
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microhs/package.nix b/pkgs/by-name/mi/microhs/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # This works around the issue
> +  HOME = "/tmp/fakehome";
> +
> +  makeFlags = [ "MCABAL=$(out)" ];
> +  buildFlags = [ "bootstrap" ];
> +
> +  passthru.tests = {
> +    hello-world = (import ./test-hello-world.nix) { inherit stdenv microhs writeTextDir; };

Thanks, I didn't realise I could use `finalPackage` for that!
