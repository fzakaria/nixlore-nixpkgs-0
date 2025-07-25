From: "jetjinser" <jetjinser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Fri, 25 Jul 2025 12:12:56 +0000
Message-ID: <427863.rc2230933087@nixpkgs.nixlore.dev>
In-Reply-To: <427863.rc2230897776@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.rc2230897776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2230933087
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    xmake
> +  ];
> +  buildInputs = [
> +    s7
> +    tbox
> +    readline
> +    # make xmake happy
> +    (writers.writeBashBin "git" "exit 0")

I'm afraid not, this is the behavior of xmake (the build system).

https://github.com/xmake-io/xmake/discussions/5699
