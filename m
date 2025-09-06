From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Sat, 06 Sep 2025 15:11:45 +0000
Message-ID: <440426.rc2327662701@nixpkgs.nixlore.dev>
In-Reply-To: <440426.rc2327410413@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.rc2327410413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2327662701
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [
> +    fuse
> +  ];
> +
> +  # mount: fusermount: exec: "fusermount": executable file not found in $PATH
> +  checkPhase = ''
> +    go test -skip TestExecuteCmdMountDefault ./...
> +  '';

Not sure on the arm64 stuff - seems like it's a dep that's failing. I'll bust out my mac here sometime this weekend and look
