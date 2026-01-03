From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Sat, 03 Jan 2026 12:09:41 +0000
Message-ID: <475728.rc2658890068@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2658659288@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2658659288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2658890068
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  postPatch = ''
> +    substituteInPlace libpince/typedefs.py \
> +      --replace-fail "/bin/gdb" "${lib.getExe' gdb "gdb"}"
> +
> +    substituteInPlace libpince/debugcore.py \
> +      --replace-fail "sudo" "${lib.getExe' sudo "sudo"}"

I put it in as you can have other versions of sudo within your system. I use doas most of the time so I overwrite the base sudo bin with a simple doas alias.

The other reason I put this in is because I can't find a clean way to add in a check for `security.sudo.enable = true`, and therefore if you don't enable it you cannot run the program at all.

However, at least with this way you get an sudo error instead of a more confusing one.

I'll look into `/run/wrappers`.

Thanks for your comments guys.
