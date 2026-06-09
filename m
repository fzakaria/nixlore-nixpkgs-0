From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.17.0
Date: Tue, 09 Jun 2026 19:21:32 +0000
Message-ID: <529669.rc3383249330@nixpkgs.nixlore.dev>
In-Reply-To: <529669.rc3376541688@nixpkgs.nixlore.dev>
References: <529669@nixpkgs.nixlore.dev> <529669.rc3376541688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529669#discussion_r3383249330
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X=main.version=${finalAttrs.version}"
> +    "-X=main.commit=${finalAttrs.src.rev}"
> +  ];
> +
> +  preBuild = ''
> +    npm --prefix="$npmRoot" run build

Doing this causes an infinite loop for some reason

```
error: Cannot build '/nix/store/yhxzh5ywbcipzm7zl2zmgkn905f38mlf-bindery-1.17.0.drv'.
       Reason: builder failed due to signal 11 (Segmentation fault).
       Output paths:
         /nix/store/gj48pm9spn44slq4v5hlhlc5msrf4iks-bindery-1.17.0
       Last 25 log lines:
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       > Executing npmBuildHook
       For full logs, run:
         nix log /nix/store/yhxzh5ywbcipzm7zl2zmgkn905f38mlf-bindery-1.17.0.drv
```
