From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] esptool: move to python-modules
Date: Mon, 06 Jul 2026 13:21:22 +0000
Message-ID: <537354.c4893277619@nixpkgs.nixlore.dev>
In-Reply-To: <537354@nixpkgs.nixlore.dev>
References: <537354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537354#issuecomment-4893277619
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda yes, it does. There is a direct `import esptool` as well as a `python -m esptool` invocation.
Since upstream esphome specifies esptool as a direct, normal Python dependency, I see no real reason for all the workarounds (`pythonRemoveDeps`) we currently perform, deviating from upstream and potentially causing churn in the future. See 4290100c70c0d86f244210cd9ceced889fbcdb05 for the removed workarounds.
On the other hand, I can't really think of any benefits of the current approach.
