From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: init at 0.18
Date: Wed, 18 Mar 2026 21:28:57 +0000
Message-ID: <500994.rc2956355695@nixpkgs.nixlore.dev>
In-Reply-To: <500994.rc2954186598@nixpkgs.nixlore.dev>
References: <500994@nixpkgs.nixlore.dev> <500994.rc2954186598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500994#discussion_r2956355695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubiswitch/package.nix b/pkgs/by-name/yu/yubiswitch/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    mkdir -p "$out/Applications"
> +    cp -R *.app "$out/Applications"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

If it won't work with nix run than setting meta.mainProgram defeats the purpose, but we can symlink the binary to there if starting it like that works.

Not every programs has mainProgram set which sometimes is just because it was forgotten or not done yet.
