From: "mx6436" <mx6436@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.1.0
Date: Thu, 21 May 2026 01:42:43 +0000
Message-ID: <522416.rc3278126610@nixpkgs.nixlore.dev>
In-Reply-To: <522416.rc3278009523@nixpkgs.nixlore.dev>
References: <522416@nixpkgs.nixlore.dev> <522416.rc3278009523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522416#discussion_r3278126610
X-GitHub-Login: mx6436
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +        --prefix PATH : ${lib.makeBinPath runtimePrograms}
> +      ''}
> +    )
> +
> +    glibPostInstallHook
> +    gappsWrapperArgsHook
> +    wrapGAppsHook
> +  '';

`symlinkJoin` doesn't seem to have a fixupPhase. In my attempts, these hooks don't get executed automatically. The current logic is borrowed from `modrinth-app`.
