From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] killport: 1.1.0 -> 2.0.0
Date: Thu, 07 May 2026 04:48:22 +0000
Message-ID: <512087.rc3198991423@nixpkgs.nixlore.dev>
In-Reply-To: <512087.rc3198105826@nixpkgs.nixlore.dev>
References: <512087@nixpkgs.nixlore.dev> <512087.rc3198105826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512087#discussion_r3198991423
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/killport/package.nix b/pkgs/by-name/ki/killport/package.nix
> @@ -2,34 +2,49 @@
> [...]
>      "--skip=test_dry_run_option"
>      "--skip=test_basic_kill_process"
> +    "--skip=test_unix_process_kill_"
> +    "--skip=macos::tests::test_find_target_processes"
>    ];
>  
> +  # Most tests fail in sandboxed build on darwin
> +  doCheck = !stdenv.hostPlatform.isDarwin;

That worked - thank you!
