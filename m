From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nvbandwidth: init at 0.9
Date: Thu, 30 Apr 2026 15:19:33 +0000
Message-ID: <514881.rc3168985180@nixpkgs.nixlore.dev>
In-Reply-To: <514881.rc3168978103@nixpkgs.nixlore.dev>
References: <514881@nixpkgs.nixlore.dev> <514881.rc3168978103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514881#discussion_r3168985180
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvbandwidth/package.nix b/pkgs/by-name/nv/nvbandwidth/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      --replace-fail 'file(READ "/etc/os-release" OS_RELEASE_CONTENT)' "" \
> +      --replace-fail \
> +        'if(NOT OS_RELEASE_CONTENT MATCHES "ID=.*fedora|azurelinux")' \
> +        'if(FALSE)'
> +  '';
> +
> +  env = {
> +    NIX_LDFLAGS = toString [

See: https://github.com/NixOS/nixpkgs/blob/b63a3a39915fd6cccc970e38f3f8c05817e0c9cc/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
