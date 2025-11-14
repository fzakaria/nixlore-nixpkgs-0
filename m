From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc: migrate to by-name
Date: Fri, 14 Nov 2025 16:36:23 +0000
Message-ID: <461630.rc2528181404@nixpkgs.nixlore.dev>
In-Reply-To: <461630.patch.ac700b363449@nixpkgs.nixlore.dev>
References: <461630@nixpkgs.nixlore.dev> <461630.patch.ac700b363449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461630#discussion_r2528181404
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asc/package.nix b/pkgs/by-name/as/asc/package.nix
> @@ -78,9 +78,9 @@ stdenv.mkDerivation {
> [...]
>      homepage = "https://www.asc-hq.org/";
>  
> -    license = licenses.gpl2Plus;
> +    license = lib.licenses.gpl2Plus;
>  
> -    maintainers = with maintainers; [ raskin ];
> -    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ raskin ];

Inconsistent use of `with` scope. Line 83 uses `with lib.maintainers` while lines 81 and 84 use explicit `lib.` prefixes. For consistency with the rest of the meta block, change this to `maintainers = [ lib.maintainers.raskin ];`.
```suggestion
    maintainers = [ lib.maintainers.raskin ];
```
