From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 17:36:53 +0000
Message-ID: <514876.rc3220921041@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3214954824@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3214954824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3220921041
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,290 @@
> [...]
> +  preBuild = lib.optionalString downloadDocs ''
> +    ln -s ${finalAttrs.docs} ../tarfiles/${finalAttrs.docs.name}
> +    make -C libraries all-in-Macaulay2-docs
> +  '';
> +
> +  buildFlags = lib.optionals downloadDocs [
> +    #"CheckDocumentation=false"
> +    "MakeDocumentation=false"

Okay, also removing the commented flags (never meant to commit those in the first place).
