From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fork: init at 2.57.1
Date: Wed, 08 Oct 2025 23:34:16 +0000
Message-ID: <449687.rc2415235804@nixpkgs.nixlore.dev>
In-Reply-To: <449687.rc2415008895@nixpkgs.nixlore.dev>
References: <449687@nixpkgs.nixlore.dev> <449687.rc2415008895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449687#discussion_r2415235804
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fork/package.nix b/pkgs/by-name/gi/git-fork/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    ln -s "$out/Applications/Fork.app/Contents/MacOS/Fork" "$out/bin/fork"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

`meta = with lib;` is specifically considered an antipattern. Elsewhere its fine. Also, top-level `with lib;`s are bad but obviously you're not doing that here.
