From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 30 Sep 2025 13:14:33 +0000
Message-ID: <434721.rc2391410871@nixpkgs.nixlore.dev>
In-Reply-To: <434721.rc2306767007@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.rc2306767007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2391410871
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -144,6 +180,7 @@ buildNpmPackage {
>      # directory.
>      makeWrapper "${lib.getExe nodejs}" "$out/bin/cryptpad" \
>        --add-flags "$out_cryptpad/server.js" \
> +      --run "mkdir -p \$HOME/.local/share/cryptpad && cd \$HOME/.local/share/cryptpad" \

Ah; that's what that mkdir error was about...!

It didn't actually bother me because my service starts with an empty path and it just errored out on "mkdir: no such file or directory" (and that didn't fail the whole script because of the `&& cd` conditional), but please don't forget to remove it :)
