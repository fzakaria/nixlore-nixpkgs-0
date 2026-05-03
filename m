From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.0.2 -> 2.1.2
Date: Sun, 03 May 2026 00:24:13 +0000
Message-ID: <516001.rc3177411222@nixpkgs.nixlore.dev>
In-Reply-To: <516001.patch.5b54c1e6a858@nixpkgs.nixlore.dev>
References: <516001@nixpkgs.nixlore.dev> <516001.patch.5b54c1e6a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516001#discussion_r3177411222
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fscan/package.nix b/pkgs/by-name/fs/fscan/package.nix
> @@ -6,16 +6,18 @@
> [...]
> -    hash = "sha256-wvtabfLoPKCmoWL083z1c3g0iOQRtTtgwZxozIaeiw0=";
> +    hash = "sha256-Xc6SNmVPxBxcY7PH27562soejIrMXQtb09Djd0gONCo=";
>    };
>  
> -  vendorHash = "sha256-hDe5IMvOUeAvst8mCWNMCRWcPyJ9Ufomv1Zpjxgcj/0=";
> +  vendorHash = "sha256-ihaGbm4iLjwvTzM278wuwom8LrmHB3WgmbfcJxtkbYc=";
> +
> +  subPackages = [ "." ];

`subPackages = [ \".\" ];` is often the default for `buildGoModule`, so setting it explicitly can be redundant and adds maintenance noise. If this is required due to an upstream layout change, consider adding a short comment explaining why it’s needed; otherwise, it’s better to omit it.
