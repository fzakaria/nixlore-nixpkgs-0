From: "jsqu4re" <jsqu4re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wtp: init at 2.10.3
Date: Thu, 09 Jul 2026 14:35:54 +0000
Message-ID: <539946.rc3552446406@nixpkgs.nixlore.dev>
In-Reply-To: <539946.rc3552263162@nixpkgs.nixlore.dev>
References: <539946@nixpkgs.nixlore.dev> <539946.rc3552263162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539946#discussion_r3552446406
X-GitHub-Login: jsqu4re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtp/package.nix b/pkgs/by-name/wt/wtp/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-zsSNo1MQgpvH3ZSd3kmvdIpOCVJgSu1/pYLltx/9dZg=";
> +
> +  subPackages = [ "cmd/wtp" ];
> +  __structuredAttrs = true;
> +
> +  checkFlags = [ "-skip=TestAddCommand_Integration" ];

``` nix
  nativeCheckInputs = [ gitMinimal ];

  preCheck = ''
    if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
      git init .
      git config user.name "nixpkgs"
      git config user.email "nixpkgs@example.invalid"
      touch .nixpkgs-wtp-test
      git add .nixpkgs-wtp-test
      git commit -m "Init test repo" >/dev/null
    fi
  '';
```

something like this would provide a git repo for the test to be executed in. I can add this to the PR
