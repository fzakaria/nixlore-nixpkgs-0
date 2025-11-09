From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix impersonation with curl-cffi
Date: Sun, 09 Nov 2025 17:58:39 +0000
Message-ID: <460076.rc2508223194@nixpkgs.nixlore.dev>
In-Reply-To: <460076.patch.d2862efc9e93@nixpkgs.nixlore.dev>
References: <460076@nixpkgs.nixlore.dev> <460076.patch.d2862efc9e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460076#discussion_r2508223194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -98,6 +102,14 @@ python3Packages.buildPythonApplication rec {
>    doCheck = false;
>  
>    postInstall = ''
> +    # Check for "unsupported" string in yt-dlp -v output.

This could be done in checkPhase and only when not going cross
