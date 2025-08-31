From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Sun, 31 Aug 2025 19:20:59 +0000
Message-ID: <438551.r3171766197@nixpkgs.nixlore.dev>
In-Reply-To: <438551@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#pullrequestreview-3171766197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> In fact, rapidocr-onnxruntime should be renamed to rapidocr according to its [release note](https://github.com/RapidAI/RapidOCR/releases/tag/v2.0.1)

Please do that. Versioned attributes are not allowed in `python-packages.nix`.
In fact, I suggest we add a new package `python3Packages.rapidocr` and revert ea9aaaf8d322b05a12fe3339d403fde6a4020476 and maybe f36ece2a4790ef1862708d33aa32c88f77e9bd30.
Make sure to add `passthru.skipBulkUpdate` and `# nixpkgs-update: no auto update` so rapidocr-onnxruntime isn't updated again in the future.
