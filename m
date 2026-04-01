From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 16:02:31 +0000
Message-ID: <504524.rc3023062752@nixpkgs.nixlore.dev>
In-Reply-To: <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3023062752
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +        else
> +          "-shared -Wl,-soname,libbase91.so";
> +    in
> +    ''
> +      $CC -O2 -fPIC ${sharedFlags} -o ${sharedLib} base91.c
> +      $CC -O2 -c base91.c -o base91.o
> +      $AR crs libbase91.a base91.o
> +    '';

Custom `buildPhase` does not call `runHook preBuild`/`postBuild`. Omitting these hooks can break stdenv features and user overrides (e.g., hardening or wrapper hooks) that rely on them. Please add the standard hooks around the manual compile commands (and similarly for install).
