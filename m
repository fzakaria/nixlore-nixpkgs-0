From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Sat, 03 Jan 2026 11:42:09 +0000
Message-ID: <475728.rc2658878919@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2658659288@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2658659288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2658878919
X-GitHub-Login: TomaSajt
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

So leaving it as just `sudo` is fine, right?, since the proper setuid sudo it will be on the PATH
