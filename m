From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-oneapi-toolkit: init at 2026.0.0.198, replace intel-oneapi.{base,hpc}
Date: Tue, 05 May 2026 14:32:37 +0000
Message-ID: <516662.rc3189256964@nixpkgs.nixlore.dev>
In-Reply-To: <516662.rc3186967774@nixpkgs.nixlore.dev>
References: <516662@nixpkgs.nixlore.dev> <516662.rc3186967774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662#discussion_r3189256964
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
> @@ -0,0 +1,343 @@
> [...]
> +        sed -i "s|url = \".*\";|url = \"$url\";|" "$file"
> +        sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
> +      '';
> +    });
> +
> +  # Figured out by looking at autoPatchelfHook failure output
> +  depsByComponent = rec {
> +    advisor = [

Ah, you're right

Though I'm not certain it should continue to be packaged, from [Intel's Page](https://www.intel.com/content/www/us/en/developer/tools/oneapi/advisor-download.html):

> Intel® Advisor is being deprecated and will not be included in the Intel® oneAPI Toolkit starting from the 2026.0 Release. You can still download it as a stand-alone package, but it will be discontinued in 2026 or later.
