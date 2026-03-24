From: "laxect" <laxect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: fix asus-shutdown service unit file in Asusctl
Date: Tue, 24 Mar 2026 07:11:40 +0000
Message-ID: <502891.rc2979497785@nixpkgs.nixlore.dev>
In-Reply-To: <502891.rc2979279913@nixpkgs.nixlore.dev>
References: <502891@nixpkgs.nixlore.dev> <502891.rc2979279913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502891#discussion_r2979497785
X-GitHub-Login: laxect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
> @@ -50,6 +50,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --replace-fail /usr/bin/asusd $out/bin/asusd \
>        --replace-fail /bin/sleep ${lib.getExe' coreutils "sleep"}
>  
> +    substituteInPlace data/asus-shutdown.service \
> +      --replace-fail /usr/bin/asus-shutdown $out/bin/asus-shutdown \

Trailing slash removed
