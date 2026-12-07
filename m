From: "huaxel" <huaxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trufflehog: disable self-update without a wrapper flag
Date: Mon, 07 Dec 2026 22:58:46 +0000
Message-ID: <598500.c7498822087@nixpkgs.nixlore.dev>
In-Reply-To: <598500@nixpkgs.nixlore.dev>
References: <598500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598500#issuecomment-7498822087
X-GitHub-Login: huaxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simpler fix might be possible.  

Saw that there was commit [upstream](https://github.com/trufflesecurity/trufflehog/commit/02cfdef9d430f383b3bac8d7d68298db879b5b9f) that removes the issue that the [wrapper](https://github.com/NixOS/nixpkgs/pull/365996) was created to [solve](https://github.com/trufflesecurity/trufflehog/issues/3290) back in '24. Now instead of that error message it logs a warning, turns off auto-update and lets the scan run

I've tested it locally (version 3.100.1 + the dependency bump to overseer 1.2.9) and it scanned successfully from the Nix store, worked both with and without --no-update and didn't need a wrapper or whatever else. Without the flag, it logged a warning but continued.

So the solution might be to wait for the nixpkgs update to the trufflehog release containing that commit and then remove the wrapper.
