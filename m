From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: 1.11.3-6583016683339776 -> 1.11.3
Date: Wed, 19 Nov 2025 09:36:35 +0000
Message-ID: <463071.c3551747276@nixpkgs.nixlore.dev>
In-Reply-To: <463071@nixpkgs.nixlore.dev>
References: <463071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463071#issuecomment-3551747276
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be super nice if we could preconfigure chromium/playwright to work with antigravity so it can run it's agentic stuff in a browser. 

When I try to launch the browser (via chrome icon on Antigravity’s title bar), I get this in the Output > Antigravity log:
```
exa.language_server_pb.LanguageServerService/SmartOpenBrowser (unknown): Failed to smart open browser: failed to create browser context: failed to install playwright: could not install driver: could not install driver: could not run driver: exit status 127
```

There is a wiki article here that says this can be fixed for VS Code: https://nixos.wiki/wiki/Playwright but thus far setting environment variables before starting Antigravity haven't worked for me:
```sh
nix profile add nixpkgs#playwright-driver.browsers
export PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true
export PLAYWRIGHT_BROWSERS_PATH=$(nix eval --raw nixpkgs#playwright-driver.browsers)
export PLAYWRIGHT_LAUNCH_OPTIONS_EXECUTABLE_PATH=${PLAYWRIGHT_BROWSERS_PATH}/chromium-*
echo $PLAYWRIGHT_LAUNCH_OPTIONS_EXECUTABLE_PATH
/nix/store/4dy8837nyckcc5a6f8034wnb8v7hc9wh-playwright-browsers/chromium-1181
antigravity -n .
export PLAYWRIGHT_LAUNCH_OPTIONS_EXECUTABLE_PATH=${PLAYWRIGHT_BROWSERS_PATH}/chromium-*/chrome-linux/chrome
antigravity -n .
```
