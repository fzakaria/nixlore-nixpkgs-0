From: "mbarneyjr" <mbarneyjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Sun, 08 Mar 2026 19:42:18 +0000
Message-ID: <489310.c4019852683@nixpkgs.nixlore.dev>
In-Reply-To: <489310@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#issuecomment-4019852683
X-GitHub-Login: mbarneyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current commit has a build-from-source approach. The upstream project build involves a webpack config that tries to run its own `npm ci` command to a temp node_modules directory that would break when running in the sandbox, so I've patched the webpack config to skip that step and just copy the `node_modules` that gets produced from `buildNpmPackage` itself. The build-from-source approach makes this package more accessible to those that prefer/require `fromSource`, but the upstream build process is a bit atypical so this package isn't as "pure" to the upstream in that sense. I'm happy to maintain the package under either approach that we feel would be best for nixpkgs

I've tested the build and it still seems to function on my macos and nixos machines, verified with my neovim config running it

(if we're happy with the from-source approach I'll remove the `update.sh` and `sources.json`)
