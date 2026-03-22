From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wizql: init at 1.7.2
Date: Sun, 22 Mar 2026 06:15:08 +0000
Message-ID: <502041.rc2971129020@nixpkgs.nixlore.dev>
In-Reply-To: <502041.rc2971083800@nixpkgs.nixlore.dev>
References: <502041@nixpkgs.nixlore.dev> <502041.rc2971083800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502041#discussion_r2971129020
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wizql/package.nix b/pkgs/by-name/wi/wizql/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      }
> +    else if with stdenvNoCC.hostPlatform; (isLinux && isx86_64) then
> +      {
> +        url = "https://github.com/razein97/Wizql-Issue-Tracker/releases/download/${finalAttrs.version}/WizQl_${finalAttrs.version}_amd64.deb";
> +        hash = "sha256-sapf4RX+BCG+IlPcW4gwrFFSF3hEI95RRyZCEshXb0g=";
> +      }
> +    else
> +      throw "Unsupported platform"

Thanks.  I like the idea, but I prefer to use `finalAttrs.version` inside of the URL string over having a separate `let` binding for `version`.
