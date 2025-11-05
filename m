From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stegsnow: init at 20130616-8
Date: Wed, 05 Nov 2025 09:18:42 +0000
Message-ID: <458693.rc2493633608@nixpkgs.nixlore.dev>
In-Reply-To: <458693.patch.d7bf46e113f3@nixpkgs.nixlore.dev>
References: <458693@nixpkgs.nixlore.dev> <458693.patch.d7bf46e113f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458693#discussion_r2493633608
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stegsnow/package.nix b/pkgs/by-name/st/stegsnow/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 stegsnow $out/bin/stegsnow
> +    install -Dm644 stegsnow.1 $out/share/man/man1/stegsnow.1
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine
