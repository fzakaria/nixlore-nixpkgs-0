From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsstrike: init at 3.1.6
Date: Sun, 04 Jan 2026 23:34:14 +0000
Message-ID: <459084.rc2660008409@nixpkgs.nixlore.dev>
In-Reply-To: <459084.patch.4e133797ae4d@nixpkgs.nixlore.dev>
References: <459084@nixpkgs.nixlore.dev> <459084.patch.4e133797ae4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459084#discussion_r2660008409
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xsstrike/package.nix b/pkgs/by-name/xs/xsstrike/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/xsstrike{.py,}
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/xsstrike | head -2 | grep -F 'v${version}'

Perhaps `versionCheckHook` could help here.
