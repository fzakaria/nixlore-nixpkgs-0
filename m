From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Thu, 05 Feb 2026 21:20:00 +0000
Message-ID: <486972.rc2771206769@nixpkgs.nixlore.dev>
In-Reply-To: <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev> <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#discussion_r2771206769
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracearr/package.nix b/pkgs/by-name/tr/tracearr/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    pnpm run build
> +    runHook postBuild
> +  '';
> +
> +  preInstall = ''

And also looks like the tests run fine in the sandbox, so add a checkPhase please.
```suggestion
  '';
  
  doCheck = true;
  checkPhase = ''
    runHook preCheck
    
    pnpm run test
    
    runHook postCheck
  '';
  
  preInstall = ''
```
