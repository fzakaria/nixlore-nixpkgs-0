From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: launches bun instead of opencode
Date: Sun, 09 Nov 2025 20:18:40 +0000
Message-ID: <460123.c3508801316@nixpkgs.nixlore.dev>
In-Reply-To: <460123@nixpkgs.nixlore.dev>
References: <460123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460123#issuecomment-3508801316
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until we figured out how to build the new version from source (see #457816) we switched to using binary installations. In the derivation, I forgot to add `dontStrip = true`, which allowed Nix to strip the binary. Stripping the binary somehow removes everything except bun itself. I didn't catch this because I'm on `aarch64-darwin`, and the issue only affects Linux systems.

I've submitted a fix in #458411, but it hasn't been merged to `nixos-unstable`​ yet. You have a few options:

1.  Wait a few days until `master`​ gets merged into `nixos-unstable`​
2.  Apply an overlay to the package and add `dontStrip = true` yourself
3.  Use [numtide/nix-ai-tools](https://github.com/numtide/nix-ai-tools) instead - this has the advantage of daily `opencode`​ updates, compared to the 3-5 day cycle on `nixpkgs`​plus the time until `master` gets merged into `nixos-unstable`.
