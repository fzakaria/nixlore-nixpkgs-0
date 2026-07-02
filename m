From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian-headless: init at 0.0.14
Date: Thu, 02 Jul 2026 15:41:09 +0000
Message-ID: <537074.rc3514334072@nixpkgs.nixlore.dev>
In-Reply-To: <537074.rc3513000308@nixpkgs.nixlore.dev>
References: <537074@nixpkgs.nixlore.dev> <537074.rc3513000308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537074#discussion_r3514334072
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/obsidian-headless
> +    cp -r cli.js btime node_modules package.json $out/lib/obsidian-headless/

Good idea. I deleted the better-sqlite3 build dependencies and the win32 btime stuff. Reduces result from 15.01 MiB to 4.85 MiB. 

Or were you thinking of something else?
