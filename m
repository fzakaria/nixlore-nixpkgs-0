From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feature: playwright chromium headless should include `cacerts` and `fontconfig`
Date: Tue, 20 Jan 2026 09:11:31 +0000
Message-ID: <481895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481895
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was encountering when using the below `devenv` shell module, that 
the [`chromium-headless-shell`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/playwright/chromium-headless-shell.nix) comes without a fontconfig setup and also not with cacerts (not sure if they are provided in the zip?).

As playwright uses this as the default, font rendering will just crash by default, which is a bit sad.

1. I was wondering: wouldn't it be a good idea to include (`overrideAttrs`: `withFontConfig` etc) 
   the font-config as in [chromium.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/playwright/chromium.nix#L100)
   
2. The same for the `cacerts`?


```nix
{ config, pkgs, ... }:
            let
              browsers =
                (builtins.fromJSON (builtins.readFile "${pkgs.playwright-driver}/browsers.json")).browsers;
              chromium-rev = (builtins.head (builtins.filter (x: x.name == "chromium") browsers)).revision;
            in
            {?k
              packages = [
                python
                pkgs.uv
              ];

              env = {
                UV_PROJECT_ENVIRONMENT = "${config.env.DEVENV_STATE}/venv"; # Force uv not to download a Python binary when the version in pyproject.toml does not match the one installed by devenv
                UV_PYTHON_DOWNLOADS = "never";
                UV_PYTHON_PREFERENCE = "only-system";
                UV_PYTHON = "${pkgs.lib.getExe python}";
                PYTHONPATH = "${python}/${python.sitePackages}";

                PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "true";
                PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true";
                PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright.browsers}";
                PLAYWRIGHT_LAUNCH_OPTIONS_EXECUTABLE_PATH = "${pkgs.playwright.browsers}/chromium-${chromium-rev}/chrome-linux/chrome";

                # IMPORTANT: Without this, the headless chromium is crashing.
                FONTCONFIG_PATH = "${pkgs.fontconfig.out}/etc/fonts";
                FONTCONFIG_FILE = "${pkgs.fontconfig.out}/etc/fonts/fonts.conf";
              };

              enterShell = ''
                fc-cache -r >/dev/null 2>&1 || true
              '';
            }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481895
