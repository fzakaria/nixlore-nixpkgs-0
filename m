From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ironbar: add systemd user service support
Date: Tue, 27 Oct 2026 03:16:24 +0000
Message-ID: <578887.rc4384751565@nixpkgs.nixlore.dev>
In-Reply-To: <578887.patch.e1671bcdb5db@nixpkgs.nixlore.dev>
References: <578887@nixpkgs.nixlore.dev> <578887.patch.e1671bcdb5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578887#discussion_r4384751565
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -73,6 +73,12 @@ rustPlatform.buildRustPackage rec {
>  
>    runtimeDeps = [ luajitPackages.lgi ];
>  
> +  postInstall = ''
> +    install -Dm644 "$src/ironbar.service" "$out/lib/systemd/user/ironbar.service"
> +    substituteInPlace "$out/lib/systemd/user/ironbar.service" \
> +      --replace-fail '/usr/bin/ironbar' "$out/bin/ironbar"

Can we move this to postPath and patch the source file directly?
