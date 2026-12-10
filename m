From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-chromium: init at 156.0.8078.4
Date: Thu, 10 Dec 2026 10:40:33 +0000
Message-ID: <572572.c7583257896@nixpkgs.nixlore.dev>
In-Reply-To: <572572@nixpkgs.nixlore.dev>
References: <572572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572572#issuecomment-7583257896
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Before going further, I wanted to check what you actually need. I'm hesitant to add a top-level package that wraps playwright's internal browser layout. It makes the per-arch directory structure a public interface, and the version lags Chrome stable, which runs into the browser maintainership policy.

On Darwin, `google-chrome` is already packaged, and I've confirmed it works with chrome-devtools-mcp on aarch64-darwin:

```
npx chrome-devtools-mcp@latest --executablePath "${google-chrome}/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
```

Would that cover your use case? Or do you specifically need the Playwright-pinned Chrome (e.g. to match your Playwright tests)? If it's the latter, I'd rather expose the executable path as a passthru on `playwright-driver.components.chromium` than add a new package.
