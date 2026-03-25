From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Wed, 25 Mar 2026 14:50:29 +0000
Message-ID: <501153.rc2988776176@nixpkgs.nixlore.dev>
In-Reply-To: <501153.rc2971687727@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev> <501153.rc2971687727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#discussion_r2988776176
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    sed -i "s|Exec=OscGoesBrrr|Exec=$out/bin/OscGoesBrrr|" $out/share/applications/oscgoesbrrr.desktop
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

I gave this a shot, but I kept running into issues with either the updater failing to get `pname` of `pnpmDeps` or using the same hash for both `src` and `pnpmDeps`.
