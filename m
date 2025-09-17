From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 17 Sep 2025 19:40:09 +0000
Message-ID: <443747.rc2356576298@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2356385683@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2356385683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2356576298
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    substituteInPlace src/gophernicus.h \
> +      --replace-fail 'SAFE_PATH    "/usr/bin:/bin"' 'SAFE_PATH    "/usr/bin:/bin:/run/gophernicus/bin"'
> +  '';
> +
> +  configureFlags = [
> +    "--gopherroot=${placeholder "out"}/share/gophernicus/gopher"
> +    "--systemd=${placeholder "out"}/lib/systemd/system"

Added `--listener=mac` for darwin, could you test building it?
