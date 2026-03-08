From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Sun, 08 Mar 2026 02:04:11 +0000
Message-ID: <463065.rc2901120040@nixpkgs.nixlore.dev>
In-Reply-To: <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev> <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#discussion_r2901120040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafu/package.nix b/pkgs/by-name/ya/yafu/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +    local dataDir="$out/share/$pname"
> +    mkdir -p $dataDir
> +    install -Dm644 docfile.txt -t $dataDir
> +    install -Dm644 yafu.ini -t $dataDir
> +
> +    sed -i "s|ecm_path=../ecm-install/bin/ecm|ecm_path=${ecm}/bin/ecm|" $dataDir/yafu.ini
> +    sed -i "s|ggnfs_dir=factor/lasieve5_64/bin/avx512/|ggnfs_dir=$out/libexec/yafu/|" $dataDir/yafu.ini

This should use substituteInPlace --replace-fail
