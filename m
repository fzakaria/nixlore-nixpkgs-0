From: "BIOS9" <BIOS9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slinktool: init at 4.5.0
Date: Sun, 04 Jan 2026 09:34:28 +0000
Message-ID: <476795.rc2659535286@nixpkgs.nixlore.dev>
In-Reply-To: <476795.rc2659523741@nixpkgs.nixlore.dev>
References: <476795@nixpkgs.nixlore.dev> <476795.rc2659523741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476795#discussion_r2659535286
X-GitHub-Login: BIOS9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slinktool/package.nix b/pkgs/by-name/sl/slinktool/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/bin
> +    install -m755 slinktool $out/bin/slinktool
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = {
> +    version = stdenv.mkDerivation {

Thanks for this suggestion, I was not aware that versionCheckHook would handle the missing PATCH version in the output of slinktool, but it seems to work well.
