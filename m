From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Tue, 06 Oct 2026 17:07:30 +0000
Message-ID: <557198.rc4198241005@nixpkgs.nixlore.dev>
In-Reply-To: <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4198241005
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix

Investigating ways to keep Bun's output hash more stable, I found that the `--linker isolated` bun flag does the trick to keep the hash stable across `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`. Testing, they give the same hash for all three platforms despite removing the environment variable.

To be clear, the update script is absolutely still required, as it can't update the library version, nor the output hash for this derivation.
