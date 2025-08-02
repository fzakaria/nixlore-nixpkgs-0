From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BK7231GUIFlashTool: init at 50
Date: Sat, 02 Aug 2025 00:45:05 +0000
Message-ID: <430231.rc2249041442@nixpkgs.nixlore.dev>
In-Reply-To: <430231.patch.494e60faa8ff@nixpkgs.nixlore.dev>
References: <430231@nixpkgs.nixlore.dev> <430231.patch.494e60faa8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430231#discussion_r2249041442
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/BK7231GUIFlashTool/package.nix b/pkgs/by-name/bk/BK7231GUIFlashTool/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    cp -r BK7231Flasher/bin/Release/* $out/lib/BK7231GUIFlashTool/
> +    makeWrapper ${mono}/bin/mono $out/bin/BK7231Flasher \
> +      --add-flags "$out/lib/BK7231GUIFlashTool/BK7231Flasher.exe" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk2 ]}"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

nit: I think a top level `with lib;` is generally discouraged [source](https://github.com/NixOS/nixpkgs/pull/293767)
