From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgrep: init at 1.0.4
Date: Tue, 08 Sep 2026 06:50:45 +0000
Message-ID: <560966.rc3955120200@nixpkgs.nixlore.dev>
In-Reply-To: <560966.rc3952343590@nixpkgs.nixlore.dev>
References: <560966@nixpkgs.nixlore.dev> <560966.rc3952343590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560966#discussion_r3955120200
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ];
> +  cargoInstallFlags = [
> +    "--path"
> +    "tgrep-cli"
> +  ];
> +
> +  # Most integration tests spawn `tgrep serve` and talk to it over 127.0.0.1 TCP, and the watcher tests rely on FSEvents; neither is available in the darwin sandbox.
> +  doCheck = !stdenv.hostPlatform.isDarwin;

not only __darwinAllowLocalNetworking, also need file watchers in sandbox
