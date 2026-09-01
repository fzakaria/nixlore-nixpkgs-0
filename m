From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Tue, 01 Sep 2026 20:40:26 +0000
Message-ID: <548899.rc3908243692@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3908243692
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loops-server/package.nix b/pkgs/by-name/lo/loops-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    nodejs
> +    npmHooks.npmConfigHook
> +    npmHooks.npmBuildHook
> +    npmHooks.npmInstallHook
> +  ];
> +
> +  postBuild = ''
> +    npm run build

if npmHooks.npmBuildHook is set why do we need to run build here? is 
php.buildComposerProject2 setting the build phase? i'd probably check for config/install hooks as well
