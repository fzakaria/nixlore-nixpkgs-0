From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn: 4.2.0 -> 4.14.0
Date: Mon, 25 Aug 2025 07:49:13 +0000
Message-ID: <436407.rc2297376024@nixpkgs.nixlore.dev>
In-Reply-To: <436407.patch.967502cfdd7d@nixpkgs.nixlore.dev>
References: <436407@nixpkgs.nixlore.dev> <436407.patch.967502cfdd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436407#discussion_r2297376024
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn/package.nix b/pkgs/by-name/ro/roslyn/package.nix
> @@ -31,7 +43,7 @@ buildDotnetModule rec {
>    nativeBuildInputs = [ unzip ];
>  
>    postPatch = ''
> -    sed -i 's/latestPatch/latestFeature/' global.json
> +    sed -i 's/patch/latestFeature/' global.json

Nit:
```suggestion
    substituteInPlace global.json \
      --replace-fail "patch" "latestFeature"
```
