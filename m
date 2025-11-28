From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undock: init at 0.10.0
Date: Fri, 28 Nov 2025 08:29:03 +0000
Message-ID: <465564.rc2570808168@nixpkgs.nixlore.dev>
In-Reply-To: <465564.rc2569886964@nixpkgs.nixlore.dev>
References: <465564@nixpkgs.nixlore.dev> <465564.rc2569886964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465564#discussion_r2570808168
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    description = "Extract contents of a container image in a local folder";
> +    homepage = "https://crazymax.dev/undock/";
> +    license = licenses.mit;
> +    mainProgram = "undock";
> +    maintainers = with lib.maintainers; [
> +      nolith
> +    ];
> +    platforms = lib.platforms.all;

it's necessary for plain mkDerivation, but Go, Rust, JS, Python and other builders already provide their own (unless the program explicitly doesn't support certain platforms)

> Should I do another PR to explicitly say that it's necessary only if not platforms = lib.platforms.all;?

nah
