From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-{,headless,demo,space-age}{,-experimental}: migrate to by-name
Date: Mon, 02 Nov 2026 21:18:14 +0000
Message-ID: <581831.c6588700346@nixpkgs.nixlore.dev>
In-Reply-To: <581831@nixpkgs.nixlore.dev>
References: <581831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581831#issuecomment-6588700346
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Daholli, thanks for the review!

To answer your questions on why this refactor is preferred:

1. **Mitigating Merge Conflicts:** `pkgs/top-level/all-packages.nix` is one of the most heavily modified files in the entire repository. Moving these variants out of the global scope and into dedicated `package.nix` files under `pkgs/by-name/fa/` completely eliminates git merge conflicts when any of the Factorio packages or neighboring packages are updated.
2. **Reducing `all-packages.nix` Bloat:** Nixpkgs architecture policy encourages moving packages to `pkgs/by-name/` to keep the top-level expression clean, modular, and easier to maintain. 
3. **Automated Discovery:** This allows the automated Nixpkgs tooling to seamlessly discover and check individual Factorio variants without needing manual structural plumbing in the global file.

Regarding the AI disclosure: I only used GitHub Copilot to help format and write out the PR description body (hence the `Assisted-by` note there), but the code change itself was entirely written by hand. I clarified this at the very top of the pull request in bold. I adapted the existing pattern from voxtype-hip.
