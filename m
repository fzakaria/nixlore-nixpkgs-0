From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigscient: init at 0.17.0
Date: Sun, 04 Oct 2026 09:07:49 +0000
Message-ID: <570091.r5405179919@nixpkgs.nixlore.dev>
In-Reply-To: <570091@nixpkgs.nixlore.dev>
References: <570091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570091#pullrequestreview-5405179919
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the PR!
Nowadays packages are usually put into `pkgs/by-name/...`instead of declaring them in `pkgs/top-level/all-packages.nix`.
To do so, discard the changes to `pkgs/top-level/all-packages.nix` and move `pkgs/development/tools/zigscient/default.nix` to `pkgs/by-name/zi/zigscient/package.nix` (you have to create the `zigscient` directory in `pkgs/by-name/zi/`).

Another thing you could do if you want: replace the deps file by the `zig.fetchDeps` pattern.
For example see: https://github.com/NixOS/nixpkgs/pull/546296/changes
Or search PRs in nixpkgs for `zig.fetchDeps` to find more examples.
