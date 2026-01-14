From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Wed, 14 Jan 2026 06:11:19 +0000
Message-ID: <475728.rc2689093499@nixpkgs.nixlore.dev>
In-Reply-To: <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2689093499
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # libscanmem
> +    pushd libscanmem-PINCE

You could possibly get away by setting sourceRoot. It prevents having to set/pass cmake flags yourself. Then move the installs to postBuild.

But not 100% sure if it matter much, though having things standard as much as possible is easier for maintenance.
