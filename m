From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Sat, 03 Jan 2026 22:42:56 +0000
Message-ID: <475728.rc2659191561@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2658659288@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2658659288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2659191561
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

I've moved all the patches to the .patch file. I think just keeping sudo is probably for the best. Trying out mixing doas and sudo is not working on my system is likely to cause more problems then it solves.
