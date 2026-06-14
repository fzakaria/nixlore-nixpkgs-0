From: "farahfinn" <farahfinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes: init at 2.3.0
Date: Sun, 14 Jun 2026 12:38:53 +0000
Message-ID: <531516.rc3409541910@nixpkgs.nixlore.dev>
In-Reply-To: <531516.rc3409412216@nixpkgs.nixlore.dev>
References: <531516@nixpkgs.nixlore.dev> <531516.rc3409412216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531516#discussion_r3409541910
X-GitHub-Login: farahfinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes/package.nix b/pkgs/by-name/ze/zennotes/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  passthru = {
> +    strictDeps = true;
> +    __structuredAttrs = true;
> +  };

The CI tests kept falling when I had those as a top level attribute with the error stating that these need to be set for a new package. Only way I could find to fix it was to have them in passthrough.
