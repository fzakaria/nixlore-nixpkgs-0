From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix impersonation with curl-cffi
Date: Tue, 11 Nov 2025 00:13:15 +0000
Message-ID: <460076.rc2512385508@nixpkgs.nixlore.dev>
In-Reply-To: <460076.rc2508223194@nixpkgs.nixlore.dev>
References: <460076@nixpkgs.nixlore.dev> <460076.rc2508223194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460076#discussion_r2512385508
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

We could drop doCheck = false and replace checkPhase with this, unless someone else has a better idea. It would make it easier to understand when the build fails and is symentically more correct I think.
