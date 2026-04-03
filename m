From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Fri, 03 Apr 2026 07:48:27 +0000
Message-ID: <504934.rc3031865786@nixpkgs.nixlore.dev>
In-Reply-To: <504934.rc3031455316@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.rc3031455316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3031865786
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +      --images=$out/images \
> +      --selection=$out/converter/font_selection.bin \
> +      --output-web=$out/fonts \
> +      --use-system=true
> +
> +    mkdir -p $out/bin
> +    cp ${x2t}/bin/x2t $out/bin
> +    cat >$out/bin/DoctRenderer.config <<EOF

Because x2t hard-codes looking for it there. Earlier I carried a patch in the onlyoffice-documentserver package to load it from ../etc instead, but that was a pain to maintain so I gave in and dropped that.

Euro-office promises to be more open to contributions, so maybe we can fix it upstream this time - but not sure if it should be a priority.
