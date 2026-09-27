From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prideflag: init at 0-unstable-2022-08-10
Date: Sun, 27 Sep 2026 16:04:47 +0000
Message-ID: <566770.rc4116008956@nixpkgs.nixlore.dev>
In-Reply-To: <566770.patch.738953713c09@nixpkgs.nixlore.dev>
References: <566770@nixpkgs.nixlore.dev> <566770.patch.738953713c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566770#discussion_r4116008956
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prideflag/package.nix b/pkgs/by-name/pr/prideflag/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "968fd9a89b67bd1675da86ef955e728f828a6060";
> +    sha256 = "sha256-jiA9c+8VkaULLAFFrK+XF3VV/bRoKFm37iA9H3ZmZRA=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  patches = [ ./fix_path.patch ];

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 prideflag "$out/bin/prideflag"
    runHook postInstall
  '';
```
