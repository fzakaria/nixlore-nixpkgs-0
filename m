From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: init at 1.9.7.3
Date: Mon, 19 Jan 2026 15:40:35 +0000
Message-ID: <479203.rc2705257633@nixpkgs.nixlore.dev>
In-Reply-To: <479203.patch.7c15ec860670@nixpkgs.nixlore.dev>
References: <479203@nixpkgs.nixlore.dev> <479203.patch.7c15ec860670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479203#discussion_r2705257633
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicq/package.nix b/pkgs/by-name/ma/magicq/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      mv $out/usr/share $out/share
> +      runHook postInstall
> +    '';
> +
> +    postFixup = ''
> +      mkdir $out/bin
> +      makeWrapper $out/opt/magicq/bin/mqqt $out/bin/magicq \
> +      --chdir $out/opt/magicq

```suggestion
      makeWrapper $out/opt/magicq/bin/mqqt $out/bin/magicq \
        --chdir $out/opt/magicq
```

Just the formatting to make CI happy.
