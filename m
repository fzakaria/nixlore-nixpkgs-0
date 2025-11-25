From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitchrevived: init
Date: Tue, 25 Nov 2025 13:55:55 +0000
Message-ID: <463239.rc2560086260@nixpkgs.nixlore.dev>
In-Reply-To: <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
References: <463239@nixpkgs.nixlore.dev> <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239#discussion_r2560086260
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitchrevived/package.nix b/pkgs/by-name/ni/nitchrevived/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    export HOME=$TMPDIR
> +    cd src
> +    nimble build -d:release -d:danger --opt:speed --passC:-march=native --passC:-O3 --passL:-s
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp nitchrevived $out/bin/

I'm not familiar with `nimble` but there's a `nimble install` command which you should probably be using.
