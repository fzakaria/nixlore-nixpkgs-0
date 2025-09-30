From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Tue, 30 Sep 2025 23:46:21 +0000
Message-ID: <431371.rc2393072233@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2393065854@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2393065854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393072233
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    rm -rf release/{engines-1_1,imageformats,platform*,swiftshader,xcbglintegrations}
> +    rm -rf release/Resources/{i18n/tool/*.exe,qss/mac}
> +
> +    # Use libexec directory for application binaries as it's more suitable than lib
> +    mkdir -p $out/libexec/dingtalk
> +    mv release/* $out/libexec/dingtalk/
> +    mkdir -p $out/bin
> +    ln -s $out/libexec/dingtalk/com.alibabainc.dingtalk $out/bin/dingtalk

I thought it was because the wrapProgram wrapper script $out/bin/dingtalk has been generated so the symbolic link is redundant?
