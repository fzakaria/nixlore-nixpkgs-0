From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharkey: Set nix-update-script
Date: Mon, 08 Sep 2025 04:29:44 +0000
Message-ID: <440764.c3264555420@nixpkgs.nixlore.dev>
In-Reply-To: <440764@nixpkgs.nixlore.dev>
References: <440764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440764#issuecomment-3264555420
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice, thanks! Does this only update the pnpm deps, or does it handle the GitLab releases too? Just so I know how closely I should be watching for new releases.

It will update `version`, `src.hash` and `pnpmDeps.hash` by default from the latest git tag that is created for a GitLab release.

To better understand automatic package updates, check out https://nix-community.org/update-bot/. If you navigate to the queue, you can estimate  approximately how long do you need to wait for this package to be updated. If you go to the logs, you can check if there was any issue with the update (eg. upstream added a library and that is required for the package to build, automatic update would fail).

You can run this update script on your machine, if you go into your fork of nixpkgs and run this rather long command: `nix-shell maintainers/scripts/update.nix --argstr skip-prompt true --argstr commit true --argstr package sharkey` (for docs check the `maintainers/scripts/update.nix` file).
