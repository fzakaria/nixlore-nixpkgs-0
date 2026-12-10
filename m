From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-chromium: init at 156.0.8078.4
Date: Thu, 10 Dec 2026 18:27:53 +0000
Message-ID: <572572.c7596227339@nixpkgs.nixlore.dev>
In-Reply-To: <572572@nixpkgs.nixlore.dev>
References: <572572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572572#issuecomment-7596227339
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210182753.CFiU9CB84vKB-q3Ud7lVjGG-XVZkMtKmC8U-OMtJW7M@z>

Hi @kalekseev, thanks so much for such a prompt reply!

> On Darwin, google-chrome is already packaged, and I've confirmed it works with chrome-devtools-mcp on aarch64-darwin. Would that cover your use case?

Unfortunately not _however_ I'll admit this is mostly going to be a me problem.

google-chrome would work on most people's machines, agreed 👍. Unfortunately, Due to managed policies at work only the bundle ID `com.google.chrome.for.testing` has the ability to use the remote debugging feature on chrome which is required for the MCP to work.

> Or do you specifically need the Playwright-pinned Chrome (e.g. to match your Playwright)

Yep! This is a part of the usecase I wanted. We're already using Playwright and so I'd rather share a version of Chromium rather than introduce another variable to the mix when figuring out why a bug is reproducible in one place but not another.

> I'd rather expose the executable path as a passthru on playwright-driver.components.chromium than add a new package.

For context, having to think about keeping the executable path up to date with whatever's in `playwright-driver` was the piece that I didn't want to have to maintain on my own - Which is why I figured I'd make this PR.

If you're suggesting something like `playwright-driver.components.chromium.executablePath` and that variable would switch between the different architecture paths like "chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing", "chrome-linux-arm64/chrome" and "chrome-linux64/chrome" depending on the Nix system arch then I'd be happy with that option :) - Let me know and i can either open an new PR or modify this one.
