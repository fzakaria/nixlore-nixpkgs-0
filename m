From: "filiptronicek" <filiptronicek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Sun, 14 Jun 2026 21:36:37 +0000
Message-ID: <529948.rc3410296859@nixpkgs.nixlore.dev>
In-Reply-To: <529948.rc3384280961@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.rc3384280961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3410296859
X-GitHub-Login: filiptronicek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    runHook preInstallCheck
> +
> +    $out/bin/ona version --dont-check-latest | grep -F ${lib.escapeShellArg finalAttrs.version}
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = ./update.py;

Just pushed the bash rewrite in d482d77c9ed0d94898979f68fc341a003a36948e
