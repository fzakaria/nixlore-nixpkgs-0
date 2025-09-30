From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Tue, 30 Sep 2025 22:49:28 +0000
Message-ID: <431371.rc2393003051@nixpkgs.nixlore.dev>
In-Reply-To: <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.patch.1d7eb31f9c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393003051
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +    rm -rf release/Resources/{i18n/tool/*.exe,qss/mac}
> +
> +    # Install files
> +    install -Dm644 version $out/version
> +    # Use libexec directory for application binaries as it's more suitable than lib
> +    mv release $out/libexec
> +    mkdir -p $out/bin
> +    ln -s $out/libexec/com.alibabainc.dingtalk $out/bin/dingtalk

```suggestion
    ln -s $out/libexec/dingtalk/com.alibabainc.dingtalk $out/bin/dingtalk
```
use $out/libexec/dingtalk
