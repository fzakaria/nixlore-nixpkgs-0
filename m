From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liteparse: init at 1.2.0
Date: Tue, 24 Mar 2026 23:47:17 +0000
Message-ID: <503172.rc2984955331@nixpkgs.nixlore.dev>
In-Reply-To: <503172.rc2984890900@nixpkgs.nixlore.dev>
References: <503172@nixpkgs.nixlore.dev> <503172.rc2984890900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503172#discussion_r2984955331
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  npmBuildScript = "build";
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/lit \
> +      --set TESSDATA_PREFIX "${tesseract}/share/tessdata"
> +  '';

Thanks @GaetanLepage !

The version check fails at present. Seems like the lock file needs to be updated ? [c.f](https://github.com/run-llama/liteparse/blob/270d558441fefdc4a53da258c5ee0cf9d5881286/package-lock.json#L3)
