From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unblob: 25.5.26 -> 26.3.30
Date: Mon, 30 Mar 2026 16:19:00 +0000
Message-ID: <504017.rc3010833286@nixpkgs.nixlore.dev>
In-Reply-To: <504017.rc3009629135@nixpkgs.nixlore.dev>
References: <504017@nixpkgs.nixlore.dev> <504017.rc3009629135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504017#discussion_r3010833286
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -115,23 +114,27 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      "test_all_handlers[filesystem.extfs]"
> +    # regression in erofs-utils 1.9 https://github.com/onekey-sec/unblob/commit/c7c9f20dd871a5694d41a95ca3041eb0c98e257a
> +    "test_all_handlers[filesystem.android.erofs]"
>    ];
>  
>    passthru = {
> -    updateScript = gitUpdater { };
> +    updateScript = nix-update-script { };

Cool! I did not know that
