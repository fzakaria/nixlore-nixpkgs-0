From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Fri, 03 Oct 2025 11:07:03 +0000
Message-ID: <431371.rc2401546722@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2401515475@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2401515475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2401546722
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +    in
> +    fetchurl {
> +      url = "https://dtapp-pub.dingtalk.com/dingtalk-desktop/xc_dingtalk_update/linux_deb/Release/com.alibabainc.dingtalk_${finalAttrs.version}_${arch}.deb";
> +      hash = selectSystem {
> +        x86_64-linux = "sha256-49pmBducAxUy7ZqQg+tdDquFeR+lJczpcF8m+VvhIo8=";
> +        aarch64-linux = "sha256-ebIKFfJ8s3w0yGXapTWYtPSz8QgLsN6ujj2k9mQFR2k=";
> +      };
> +    };

At least we can refactor to just have one call to selectSystem.  Currently it feels a bit messy.
