From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-tv-remote: init at 1.1.3
Date: Fri, 16 Oct 2026 06:27:37 +0000
Message-ID: <573204.rc4291556292@nixpkgs.nixlore.dev>
In-Reply-To: <573204.patch.fd49df2b8a9c@nixpkgs.nixlore.dev>
References: <573204@nixpkgs.nixlore.dev> <573204.patch.fd49df2b8a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573204#discussion_r4291556292
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-tv-remote/package.nix b/pkgs/by-name/an/android-tv-remote/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/tv-remote --help > /dev/null
> +  '';
> +
> +  meta = with lib; {

Avoid `with lib;` in meta. Just directly use `with lib.maintainers;`, `lib.licenses.gpl3`, and `lib.platforms.linux`
