From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wizql: init at 1.7.2
Date: Sun, 22 Mar 2026 05:41:58 +0000
Message-ID: <502041.rc2971083800@nixpkgs.nixlore.dev>
In-Reply-To: <502041.patch.980529d4cdf8@nixpkgs.nixlore.dev>
References: <502041@nixpkgs.nixlore.dev> <502041.patch.980529d4cdf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502041#discussion_r2971083800
X-GitHub-Login: viraptor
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

That's a lot of repetition. You can use `stdenv.hostPlatform.system` and use it to index a hash instead, so something like:
```
sources = {
  "aarch64-darwin" = { url = ...; hash = ...; };
  ...
};
...
src = fetchurl sources."${stdenvNoCC.hostPlatform.system}";
```
