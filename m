From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: 5.2.1 -> 5.3.0
Date: Tue, 23 Jun 2026 04:58:15 +0000
Message-ID: <534030.rc3457102916@nixpkgs.nixlore.dev>
In-Reply-To: <534030.rc3456615358@nixpkgs.nixlore.dev>
References: <534030@nixpkgs.nixlore.dev> <534030.rc3456615358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534030#discussion_r3457102916
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticker/package.nix b/pkgs/by-name/ti/ticker/package.nix
> @@ -8,16 +8,21 @@
> [...]
> -    hash = "sha256-1q+TMCYPp9AicWJZzWrrr5ukj6AcckNkp2yP4NyOm5g=";
> +    hash = "sha256-DXaW1pL0MDM6GTm1i7ns94OgBqSsR94wFYoumOZsnXo=";
>    };
>  
> -  vendorHash = "sha256-kEyZMFW1ex45yC4G9qZUOeXVdQKjcExG7hKvN8lxrDI=";
> +  postPatch = ''
> +    substituteInPlace go.mod \
> +      --replace-fail "go 1.26.4" "go 1.26.3"

The line is a minimum requirement - not an exact requirement. I think the proposed change would not improve it.
