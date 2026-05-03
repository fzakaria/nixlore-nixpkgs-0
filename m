From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.8 -> 1.36.0
Date: Sun, 03 May 2026 15:21:30 +0000
Message-ID: <516109.rc3178318969@nixpkgs.nixlore.dev>
In-Reply-To: <516109.rc3178307472@nixpkgs.nixlore.dev>
References: <516109@nixpkgs.nixlore.dev> <516109.rc3178307472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516109#discussion_r3178318969
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -10,16 +10,25 @@
> [...]
>  
> -  npmDepsHash = "sha256-dlYN2aiv6XbDXQVstfI6XIe+X5Q1lqs62eNalGTGx7k=";
> +  # Upstream lockfile is out of sync for @napi-rs/cli (spec 3.5.1, resolved
> +  # 3.2.0), which makes offline `npm ci` hit the registry. The desktop
> +  # workspace is unused here. https://github.com/bitwarden/clients/pull/20480
> +  postPatch = ''
> +    substituteInPlace package-lock.json \
> +      --replace-fail '"@napi-rs/cli": "3.5.1"' '"@napi-rs/cli": "3.2.0"'

Never mind, that leads to
> Cannot find package 'obug' imported from /build/source/apps/desktop/node_modules/@napi-rs/cli/dist/cli.js

in bitwarden-desktop. So downgrading is definitely the right move.
