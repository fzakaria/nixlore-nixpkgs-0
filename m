From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Fri, 03 Apr 2026 07:46:27 +0000
Message-ID: <504934.rc3031859838@nixpkgs.nixlore.dev>
In-Reply-To: <504934.rc3031455822@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.rc3031455822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3031859838
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +        <dictionaries>${x2t.components.dictionaries}</dictionaries>
> +      </Settings>
> +    EOF
> +
> +    echo Generating presentation themes
> +    # creates temporary files next to sources...
> +    mkdir working
> +    cp ${x2t.components.sdkjs}/slide/themes/src/* working

this is worth testing, but generally a lot of the codebase is using calls that don't follow symlinks, so I had to convert a bunch of things that I initially used symlinks for to use cp.
