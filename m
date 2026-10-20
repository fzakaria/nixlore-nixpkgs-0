From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Tue, 20 Oct 2026 12:17:47 +0000
Message-ID: <557198.rc4324819827@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4321208867@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4321208867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4324819827
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/update.sh b/pkgs/by-name/pr/proton-drive-cli/update.sh

Thanks for testing! I think this comes from setting both `src.hash` and `nodeModules.outputHash` to the same fake hash. nix-update evaluates each old hash and replaces that string everywhere in the file, so the `src` step also overwrites `nodeModules.outputHash` with the `src` hash. On a second run the `nodeModules` step then replaces both, which also leaves `src.hash` wrong.

In a real update the two old hashes are different, so this doesn't happen. I tested by downgrading to 0.8.0 with its real hashes and running `update.sh`: it produced the current 0.9.0 expression in a single run. Setting only `nodeModules.outputHash` to a fake hash also works in one run.

So I would still prefer relying on the `nix-update` script to make `update.sh` much simpler as pointed out by @PhiliPdB.
