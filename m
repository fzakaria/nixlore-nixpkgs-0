From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Mon, 03 Aug 2026 18:39:10 +0000
Message-ID: <548837.rc3706780421@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.61a85857c6f0@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.61a85857c6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3706780421
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      exit 1
> +    fi
> +
> +    runHook postCheck
> +  '';
> +
> +  postInstall = ''
> +    # checkPhase leaves cwd under tests/.

continuing from

> this checkPhase is quite extensive and complex. where does ti come from? we could consider moving it into a separate file


if check phase clobbers installation, try switching to install check phase?

or just move the big test to a standalone passthru test?
