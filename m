From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 01:44:16 +0000
Message-ID: <471851.rc2629196552@nixpkgs.nixlore.dev>
In-Reply-To: <471851.patch.fc180191def1@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.patch.fc180191def1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2629196552
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -125,7 +125,7 @@ tryHashedMirrors() {
>  set -o noglob
>  
>  urls2=
> -for url in "${urls[@]}"; do
> +for url in $urls; do

It feels odd to revert this in your first commit and then reapply it in your second commit.
