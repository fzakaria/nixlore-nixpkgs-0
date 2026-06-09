From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ds4u: Init at 0.1.1
Date: Tue, 09 Jun 2026 22:40:11 +0000
Message-ID: <514236.rc3384286435@nixpkgs.nixlore.dev>
In-Reply-To: <514236.rc3383856042@nixpkgs.nixlore.dev>
References: <514236@nixpkgs.nixlore.dev> <514236.rc3383856042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514236#discussion_r3384286435
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/ds4u/package.nix b/pkgs/by-name/ds/ds4u/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  buildInputs = rpathLibs;
> +
> +  preInstall = ''
> +    install -Dm644 $src/assets/icon.svg $out/share/icons/hicolor/scalable/apps/${finalAttrs.pname}.svg
> +  '';
> +
> +  postInstall = ''
> +    patchelf --add-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/ds4u

switched to using the autoPatchelfHook. All the libs from the build inputs need to be added anyway as the auto patcher doesnt find all of them through opendl
