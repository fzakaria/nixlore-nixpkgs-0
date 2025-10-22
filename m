From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patreon-dl: init at 3.3.1
Date: Wed, 22 Oct 2025 13:35:45 +0000
Message-ID: <453013.rc2452130007@nixpkgs.nixlore.dev>
In-Reply-To: <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
References: <453013@nixpkgs.nixlore.dev> <453013.patch.a0ef726d24e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453013#discussion_r2452130007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patreon-dl/package.nix b/pkgs/by-name/pa/patreon-dl/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +assert browser == null || browser == "chromium" || browser == "firefox";
> +
> +let
> +  browserConfig =
> +    if browser == "chromium" then
> +      "--set PUPPETEER_BROWSER chrome --set PUPPETEER_EXECUTABLE_PATH \"${chromium}/bin/chromium-browser\""
> +    else if browser == "firefox" then
> +      "--set PUPPETEER_BROWSER firefox --set PUPPETEER_EXECUTABLE_PATH \"${firefox}/bin/firefox\""

```suggestion
      "--set PUPPETEER_BROWSER firefox --set PUPPETEER_EXECUTABLE_PATH \"${lib.getExe firefox}\""
```
