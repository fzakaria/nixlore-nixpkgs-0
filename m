From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner-elements: fix notarisation
Date: Mon, 22 Sep 2025 13:55:36 +0000
Message-ID: <444622.rc2368540630@nixpkgs.nixlore.dev>
In-Reply-To: <444622.rc2368461401@nixpkgs.nixlore.dev>
References: <444622@nixpkgs.nixlore.dev> <444622.rc2368461401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444622#discussion_r2368540630
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-elements/package.nix b/pkgs/by-name/ka/karabiner-elements/package.nix
> @@ -54,6 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
>      cp -R Karabiner-DriverKit-VirtualHIDDevice.pkg/Applications Karabiner-DriverKit-VirtualHIDDevice.pkg/Library $driver
>  
>      cp "$out/Library/Application Support/org.pqrs/Karabiner-Elements/package-version" "$out/Library/Application Support/org.pqrs/Karabiner-Elements/version"
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    find $out -type f -name '._embedded.provisionprofile' -exec rm -rf {} \;

but adding that png stripper does work now, check it in apparency, pristine and clean with those patch scripts
