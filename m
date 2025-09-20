From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sat, 20 Sep 2025 18:18:18 +0000
Message-ID: <443747.rc2365750006@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2356385683@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2356385683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2365750006
X-GitHub-Login: felixalbrigtsen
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

It now builds! The `--listener=mac` is a bit confusing and difficult to test, as it uses some launchd socket activation / inetd-like mechanics. The launchd plist file includes some hardcoded paths like `/usr/local/sbin/gophernicus` and `-r/Library/GopherServer`, so we can rather mark it as broken on darwin, and someone can make a nix-darwin module with working launchd config when they need it.
