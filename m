From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barlow: move 404ing src to github
Date: Sat, 20 Dec 2025 17:17:26 +0000
Message-ID: <472748.rc2637230080@nixpkgs.nixlore.dev>
In-Reply-To: <472748.rc2637227362@nixpkgs.nixlore.dev>
References: <472748@nixpkgs.nixlore.dev> <472748.rc2637227362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472748#discussion_r2637230080
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/barlow/package.nix b/pkgs/by-name/ba/barlow/package.nix
> @@ -1,17 +1,18 @@
> [...]
> -    url = "https://tribby.com/fonts/barlow/download/barlow-${version}.zip";
> -    stripRoot = false;
> -    hash = "sha256-aHAGPEgBkH41r7HR0D74OGCa7ta7Uo8Mgq4YVtYOwU8=";
> +  src = fetchFromGitHub {
> +    owner = "jpt";
> +    repo = "barlow";
> +    rev = "v${version}";
> +    hash = "sha256-PLQxhOwEFlKMlAPY4E4gZCSq3quKRvS3ECUS+KuRzEU=";

Thanks, I missed this! I pushed and it shouldn't 404 now. Turns out despite the tag being the same (similar?), the source is very different. I diffed and the changes look okay (e.g. not malicious) to me, but worth mentioning
