From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 1.1
Date: Sat, 29 Aug 2026 04:43:40 +0000
Message-ID: <557061.rc3885612278@nixpkgs.nixlore.dev>
In-Reply-To: <557061.rc3884714190@nixpkgs.nixlore.dev>
References: <557061@nixpkgs.nixlore.dev> <557061.rc3884714190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557061#discussion_r3885612278
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # typedef int bool; deprecations
> +  env.NIX_CFLAGS_COMPILE = "-std=c17";
> +
> +  # flaky test
> +  preCheck = ''
> +    rm tests/_sh/checks/sizeof_array.c
> +  '';
> +  doCheck = true;

I also think this may (though I haven't tested) be problematic when cross compiling?
