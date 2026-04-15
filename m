From: "altano" <altano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers: runtime error when running playwright tests against webkit
Date: Wed, 15 Apr 2026 20:56:04 +0000
Message-ID: <429629.c4255408709@nixpkgs.nixlore.dev>
In-Reply-To: <429629@nixpkgs.nixlore.dev>
References: <429629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429629#issuecomment-4255408709
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, happy to try anything you can think of. Thank you for your work on this btw, I really appreciate it.

> Could you check whether WEBKIT_DISABLE_DMABUF_RENDERER: 1 helps?

changes: https://github.com/altano/playwright-webkit-github-nixpkgs/pull/1/changes
result: ❌
run: https://github.com/altano/playwright-webkit-github-nixpkgs/actions/runs/24477690679/job/71534081867?pr=1

> Alternatively, xvfb-run in front could help by providing a virtual X11 server ...

changes: https://github.com/altano/playwright-webkit-github-nixpkgs/pull/3/changes
result: ❌
run: https://github.com/altano/playwright-webkit-github-nixpkgs/actions/runs/24477696314/job/71534141600?pr=3

~I'm not sure if `nix develop --command xvfb-run pnpm test` is a proper test or not but I assume that works through any child processes being spawned.~ EDIT: changed it to `nix develop --command xvfb-run playwright test` and had [the same result](https://github.com/altano/playwright-webkit-github-nixpkgs/actions/runs/24478053995/job/71535359451?pr=3)
