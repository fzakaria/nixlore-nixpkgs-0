From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmapautomator: init at 0-unstable-2021-04-10
Date: Tue, 11 Nov 2025 22:40:19 +0000
Message-ID: <460296.rc2516041385@nixpkgs.nixlore.dev>
In-Reply-To: <460296.patch.21e97ade9aef@nixpkgs.nixlore.dev>
References: <460296@nixpkgs.nixlore.dev> <460296.patch.21e97ade9aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460296#discussion_r2516041385
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmapautomator/package.nix b/pkgs/by-name/nm/nmapautomator/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    owner = "21y4d";
> +    repo = "nmapAutomator";
> +    rev = "c5e15de8429c78aa5923010145dfac0996aba9e1";
> +    hash = "sha256-HwBvhFvGVY5q0C62XjNalQUaX7y24B1Vt8UqAIHp8/g=";
> +  };
> +
> +  # Runtime dependencies
> +  propagatedBuildInputs = [

Since this is a shell script, consider using `wrapProgram` from `makeBinaryWrapper` to extend the `PATH`, for example: https://github.com/NixOS/nixpkgs/blob/73e6ac3fd752d636b443cfa82f88dab91b5af4be/pkgs/by-name/ra/radicle-tui/package.nix#L82-L85
