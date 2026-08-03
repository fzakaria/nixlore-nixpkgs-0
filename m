From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Mon, 03 Aug 2026 19:33:51 +0000
Message-ID: <548837.rc3707118606@nixpkgs.nixlore.dev>
In-Reply-To: <548837.rc3706807639@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.rc3706807639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3707118606
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      '	mkdir -p ../bin' \
> +      '	go build -o ../bin/http_server ./...' \
> +      > src/server/Makefile
> +  '';
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

oh btw this ldflags have no effect because buildGoModule's buildPhase is overridden below
