From: "cloudglides" <cloudglides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slick: init at 2.0.166
Date: Wed, 02 Dec 2026 21:18:29 +0000
Message-ID: <591836.rc4776198633@nixpkgs.nixlore.dev>
In-Reply-To: <591836.patch.b93af75cc441@nixpkgs.nixlore.dev>
References: <591836@nixpkgs.nixlore.dev> <591836.patch.b93af75cc441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591836#discussion_r4776198633
X-GitHub-Login: cloudglides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slick/package.nix b/pkgs/by-name/sl/slick/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +    substituteInPlace src/desktop/slackUpdater.ts \
> +      --replace-fail "if (!MAC) {" "if (true) {"
> +  '';
> +
> +  node-modules = callPackage ./node-modules.nix { slick = finalAttrs.finalPackage; };
> +
> +  nativeBuildInputs = [
> +    bun

Is bun needed here? The build is just node scripts/build.ts, so I think only node-modules.nix uses it
