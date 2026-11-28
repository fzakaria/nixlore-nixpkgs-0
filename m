From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Sat, 28 Nov 2026 02:48:01 +0000
Message-ID: <582335.rc4725122923@nixpkgs.nixlore.dev>
In-Reply-To: <582335.patch.10a220c9d86e@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev> <582335.patch.10a220c9d86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#discussion_r4725122923
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128024801.TMvnyIPWo-tf1AJDWh9vOQChLO9KSdg1slz1Fuhgt-o@z>

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -1,5 +1,7 @@
>  {
> +  callPackage,
>    cctools,
> +  chromium,
>    copyDesktopItems,

Move `browser` wiring to `package.nix` (via `T3CODE_BROWSER_PATH`, matching `T3CODE_CLOUDFLARED_PATH` / `T3CODE_RESOURCE_MONITOR_PATH`) so overriding or disabling the browser doesn't rebuild `unwrapped`.

```suggestion
{
  cctools,
  copyDesktopItems,
```
