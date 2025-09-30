From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 30 Sep 2025 13:44:51 +0000
Message-ID: <434721.rc2391544458@nixpkgs.nixlore.dev>
In-Reply-To: <434721.rc2306767007@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.rc2306767007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2391544458
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -144,6 +180,7 @@ buildNpmPackage {
>      # directory.
>      makeWrapper "${lib.getExe nodejs}" "$out/bin/cryptpad" \
>        --add-flags "$out_cryptpad/server.js" \
> +      --run "mkdir -p \$HOME/.local/share/cryptpad && cd \$HOME/.local/share/cryptpad" \

hehe, yes.
I had trouble building/running the package in the same directory as the repo, hence the change of dirs.
Removing it now.
