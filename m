From: "altano" <altano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers: runtime error when running playwright tests against webkit
Date: Wed, 15 Apr 2026 16:19:24 +0000
Message-ID: <429629.c4253685195@nixpkgs.nixlore.dev>
In-Reply-To: <429629@nixpkgs.nixlore.dev>
References: <429629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429629#issuecomment-4253685195
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a very simple reproduction of this error in github actions:

repo: https://github.com/altano/playwright-webkit-github-nixpkgs
failed action run: https://github.com/altano/playwright-webkit-github-nixpkgs/actions/runs/24465190422/job/71490162130

>   pw:browser [pid=4154][err] Could not create WPE EGL display: EGL_SUCCESS. Aborting... +50ms

Notes:
- chromium and firefox work fine, no errors
- webkit test fails
- this uses playwright-test + playwright-driver.browsers from nixpkgs-unstable, currently 1.58.2
- I'm not installing `@playwright/test` from npm, the `playwright` binary comes from nixpkgs. I can confirm the error is identical if you instead run `pnpm dlx --package @playwright/test@1.58.2 playwright test`
- `playwright test`/`pnpm test` run fine on my local machine (macOS) but fails on github actions (x86_64-linux)
- https://github.com/NixOS/nixpkgs/pull/298944 explicitly calls out webkit + github actions support so I assume something has broken in between that PR landing in 2024 and today (cc @phaer)
