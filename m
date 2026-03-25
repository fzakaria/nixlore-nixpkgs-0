From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Wed, 25 Mar 2026 17:24:15 +0000
Message-ID: <501153.rc2989821699@nixpkgs.nixlore.dev>
In-Reply-To: <501153.rc2971687727@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev> <501153.rc2971687727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#discussion_r2989821699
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

How did you run the update script? I used `nix-shell maintainers/scripts/update.nix --argstr package oscgoesbrrr` and it yielded different hashes. Both `src` and `pnpmDeps` got the same hash `sha256-umv4sJkvJhtCCVwESpRCkSftxOlPuWJrlytcqIHQ4mM=`.
