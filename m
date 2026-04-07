From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 07 Apr 2026 09:19:40 +0000
Message-ID: <506150.rc3044029625@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3044016047@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3044016047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3044029625
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +        runScript = lib.getExe deriv;
> +      }
> +    else
> +      deriv;
> +in
> +finalPackage.overrideAttrs {
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];

As I previously mentioned, the hook would not work properly on Linux in that case, because it would try to call the binary before it is wrapped in FHS
