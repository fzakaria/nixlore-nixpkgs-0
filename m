From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stashcat: init at 6.52.0
Date: Fri, 28 Aug 2026 05:10:22 +0000
Message-ID: <557065.rc3878069259@nixpkgs.nixlore.dev>
In-Reply-To: <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
References: <557065@nixpkgs.nixlore.dev> <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557065#discussion_r3878069259
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stashcat/package.nix b/pkgs/by-name/st/stashcat/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    cp -r usr/share/* $out/share/
> +    cp -r opt/* $out/opt/
> +
> +    ln -s $out/opt/Stashcat/stashcat $out/bin/stashcat
> +
> +    substituteInPlace $out/share/applications/stashcat.desktop \
> +      --replace-fail "Exec=/opt/Stashcat/stashcat %U" "Exec=$out/opt/Stashcat/stashcat %U"
> +

Please add a substitueInPlace for the Icon as well
