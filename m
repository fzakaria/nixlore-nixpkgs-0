From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Wed, 07 Jan 2026 08:13:42 +0000
Message-ID: <471304.rc2667465281@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2667465281
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      rev = "495bad48b8601385daa8205ec4db504166dff18b";
> +      hash = "sha256-T4g0FR20sOxJ20H4LTmhrA2EsRe8JYXj6MB2ImkbPsY=";
> +    };
> +
> +    postPatch = "
> +      rm binaries/*/pac
> +      substituteInPlace Makefile --replace-fail 'uname -p' 'uname -m'
> +    ";

```suggestion
    postPatch = ''
      rm binaries/*/pac
      substituteInPlace Makefile --replace-fail 'uname -p' 'uname -m'
    '';
```
