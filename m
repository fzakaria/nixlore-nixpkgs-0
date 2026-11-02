From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Mon, 02 Nov 2026 16:41:11 +0000
Message-ID: <580634.rc4445042896@nixpkgs.nixlore.dev>
In-Reply-To: <580634.patch.94528f73aba7@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev> <580634.patch.94528f73aba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#discussion_r4445042896
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
> @@ -1,289 +1,82 @@
> [...]
> -            ]
> -            if not all(
> -                re.search(filter, clipboard) for filter in filters
> -            ):
> -                assert False, "Version info not correct."
> +      # chromium refuses to run as root user
> +      test-support.displayManager.auto.user = "alice";
> +      environment.variables."XAUTHORITY" = "${config.users.users.alice.home}/.Xauthority";

This probably won't work for the nspawn version where the X11 server I think is using the root authority, do you know what will happen?
