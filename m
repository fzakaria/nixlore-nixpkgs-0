From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-dl: init at 3.3.1
Date: Fri, 17 Oct 2025 20:33:05 +0000
Message-ID: <453013.rc2441180381@nixpkgs.nixlore.dev>
In-Reply-To: <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
References: <453013@nixpkgs.nixlore.dev> <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453013#discussion_r2441180381
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patreon-dl/package.nix b/pkgs/by-name/pa/patreon-dl/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +}:
> +
> +assert browser == null || browser == "chromium" || browser == "firefox";
> +
> +let
> +  browserConfig =
> +    if browser == "chromium" then
> +      "--set PUPPETEER_BROWSER chrome --set PUPPETEER_EXECUTABLE_PATH \"${chromium}/bin/chromium-browser\""

```suggestion
      "--set PUPPETEER_BROWSER chrome --set PUPPETEER_EXECUTABLE_PATH '${lib.getExe chromium}'"
```
