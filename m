From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amule: 3.0.1 -> 3.1.0; amule-api: init
Date: Fri, 02 Oct 2026 19:34:43 +0000
Message-ID: <568736.rc4169143046@nixpkgs.nixlore.dev>
In-Reply-To: <568736.patch.5fb8c5b12a73@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev> <568736.patch.5fb8c5b12a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736#discussion_r4169143046
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amule-api/package.nix b/pkgs/by-name/am/amule-api/package.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +amule.override (
> +  {
> +    monolithic = false;
> +    apiServer = true;
> +    mainProgram = "amuleapi";
> +  }
> +  // removeAttrs args [ "amule" ]

I removed this line and all of the amule packages still worked. I question whether the other packages need this now. But we can merge it and then you can make a second PR to remove the unnecessary removeAttrs.
