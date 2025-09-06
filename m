From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vapor: init at 4.105.0
Date: Sat, 06 Sep 2025 20:58:50 +0000
Message-ID: <440549.rc2328363810@nixpkgs.nixlore.dev>
In-Reply-To: <440549.patch.a75bf5ffce68@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev> <440549.patch.a75bf5ffce68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549#discussion_r2328363810
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    EOF
> +        chmod +x $out/bin/vapor-version
> +        runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { attrPath = pname; };
> +
> +  meta = with lib; {

`with lib` is not recommended anymore. So please use `lib.` properties explictly.
