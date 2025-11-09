From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix impersonation with curl-cffi
Date: Sun, 09 Nov 2025 18:16:59 +0000
Message-ID: <460076.rc2508234406@nixpkgs.nixlore.dev>
In-Reply-To: <460076.rc2508223194@nixpkgs.nixlore.dev>
References: <460076@nixpkgs.nixlore.dev> <460076.rc2508223194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460076#discussion_r2508234406
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -98,6 +102,14 @@ python3Packages.buildPythonApplication rec {
>    doCheck = false;
>  
>    postInstall = ''
> +    # Check for "unsupported" string in yt-dlp -v output.

Thank you, @SuperSandro2000, for the quick follow-up!

My understanding is that [checkPhase requires `doCheck = true;`](https://nixos.org/manual/nixpkgs/stable/#ssec-check-phase) but we have `doCheck = false;` because it requires network access.

That's why I put this test under postInstall instead of checkPhase... Is this okay, or do you have better suggestion on how to proceed?
