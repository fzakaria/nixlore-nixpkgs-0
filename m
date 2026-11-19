From: "FraI3mega" <FraI3mega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lookout: 0.3.11 -> 0.4.2
Date: Thu, 19 Nov 2026 19:42:19 +0000
Message-ID: <587418.rc4634116241@nixpkgs.nixlore.dev>
In-Reply-To: <587418.rc4632946943@nixpkgs.nixlore.dev>
References: <587418@nixpkgs.nixlore.dev> <587418.rc4632946943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587418#discussion_r4634116241
X-GitHub-Login: FraI3mega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
> @@ -84,42 +78,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    npm run build -w @lookout/shared
> -    npm run build -w @lookout/react
> -    npm run build -w @lookout/desktop
> +  postInstall = ''
> +    install -Dm644 clients/native/packaging/linux/com.hackclub.lookout.desktop $out/share/applications/com.hackclub.lookout.desktop
> +    install -Dm644 clients/native/assets/app-icon.png $out/share/icons/hicolor/128x128/apps/com.hackclub.lookout.png
> +    substituteInPlace $out/share/applications/com.hackclub.lookout.desktop \
> +      --replace "Exec=lookout" "Exec=$out/bin/lookout"

I've added the fixed version as a new PR https://github.com/NixOS/nixpkgs/pull/590560
