From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 06:29:12 +0000
Message-ID: <575839.rc4310911308@nixpkgs.nixlore.dev>
In-Reply-To: <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev> <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#discussion_r4310911308
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
> @@ -0,0 +1,225 @@
> [...]
> +  patches = [ ./nix-support.patch ];
> +
> +  # The wrapper's path only exists at build time, so the patch leaves a
> +  # placeholder for it.
> +  postPatch = ''
> +    substituteInPlace internal/autostart/autostart.go \
> +      --replace-fail '@self@' "$out/bin/magpie"
> +  '';

Think we can use replaceVars here?
