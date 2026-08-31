From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmbusmeters: init at 3.0.0
Date: Mon, 31 Aug 2026 18:52:58 +0000
Message-ID: <470414.rc3897412184@nixpkgs.nixlore.dev>
In-Reply-To: <470414.patch.abe288b72130@nixpkgs.nixlore.dev>
References: <470414@nixpkgs.nixlore.dev> <470414.patch.abe288b72130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470414#discussion_r3897412184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmbusmeters/package.nix b/pkgs/by-name/wm/wmbusmeters/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    gzip -v9 -n -c wmbusmeters.1 > $out/man/man1/wmbusmeters.1.gz
> +  '';
> +
> +  doCheck = true;
> +  checkTarget = "test";
> +  preCheck = ''
> +    # avoid building of xmq and skip these tests
> +    substituteInPlace Makefile --replace-fail "test: build/xmq" "test:"

This should also be in postPatch
