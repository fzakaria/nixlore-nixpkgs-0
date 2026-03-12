From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Thu, 12 Mar 2026 17:31:15 +0000
Message-ID: <490230.r3938459834@nixpkgs.nixlore.dev>
In-Reply-To: <490230@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#pullrequestreview-3938459834
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  postFixup = ''
    chromiumPath=$(find -L ${playwright-driver.browsers} -maxdepth 1 -name "chromium-*" | head -1)
    chromeBin=$(find -L "$chromiumPath" -name "chrome" -type f -executable | head -1)
    wrapProgram $out/bin/playwright-cli \
      --set PLAYWRIGHT_MCP_EXECUTABLE_PATH "$chromeBin"
  '';
```

I needed this part to get the browsers working
