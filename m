From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-test-driver: unbreak eval on macOS
Date: Thu, 23 Apr 2026 11:11:04 +0000
Message-ID: <512733.rc3130333812@nixpkgs.nixlore.dev>
In-Reply-To: <512733.rc3130318252@nixpkgs.nixlore.dev>
References: <512733@nixpkgs.nixlore.dev> <512733.rc3130318252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512733#discussion_r3130333812
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -59,14 +60,16 @@ buildPythonApplication {
> [...]
>    ]
>    ++ lib.optionals enableOCR [
>      imagemagick_light
>      tesseract4
> +  ]
> +  ++ lib.optionals stdenv.isLinux [
> +    vhost-device-vsock
>    ];

when i said earlier that the PR will not cause rebuilds, i did not know yet that this change is also necessary, seen that later.

then i forgot that we open the PR against master on the premise that it doesn't cause rebuilds.

how would you like to proceed with that? rebase the PR on staging-nixos?
