From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 29 Sep 2026 15:37:13 +0000
Message-ID: <541612.rc4135356066@nixpkgs.nixlore.dev>
In-Reply-To: <541612.patch.5db2eff14aa6@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev> <541612.patch.5db2eff14aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r4135356066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +  installPath = "${placeholder "out"}/lib/${finalAttrs.pname}/bin";
> +
> +  postInstall = ''
> +    cp -a ${finalAttrs.passthru.frontend} $dotnetInstallPath/UI
> +    cp ${finalAttrs.passthru.package_info} $dotnetInstallPath/../package_info
> +  ''
> +  + lib.optionalString withFFmpeg ''

Why should you use it without ffmpeg?
