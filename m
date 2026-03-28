From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: init at 0.23.3
Date: Sat, 28 Mar 2026 09:21:10 +0000
Message-ID: <498228.c4147698024@nixpkgs.nixlore.dev>
In-Reply-To: <498228@nixpkgs.nixlore.dev>
References: <498228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498228#issuecomment-4147698024
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it actually work on nixos? E.g. wouldn't the downloaded browsers depend on external libraries/interpreter and fail to launch?

`agent-browser install` would not work as you said because the downloaded binary would need patching. But if chrome / chromium or brave browser is available in PATH, agent-browser would automatically fallback to globally available browsers as seen in https://github.com/vercel-labs/agent-browser/blob/747a3772e1f827307b8d5792fefe4b3b2b049f30/cli/src/native/cdp/chrome.rs#L458-L479. `agent-browser` also support manually specifying chrome path in args.
