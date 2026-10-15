From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Thu, 15 Oct 2026 17:26:33 +0000
Message-ID: <557198.rc4286172311@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4285324014@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4285324014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4286172311
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix

Thanks for the review!

Good idea, I switched the old mechanism in `update.sh` to `nix-update --version-regex 'cli/v(.*)' --custom-dep nodeModules`. If the version changed, the script reads `jsVersion` from the top entry of `client/js/CHANGELOG.md` in the fetched source, so it no longer needs to clone the repo. I tested it by downgrading to 0.8.0 and running it, which reproduced the current 0.9.0 `package.nix` exactly.

I already added `passthru.updateScript`in [L65](https://github.com/NixOS/nixpkgs/blob/62e0dabf95d4e20cec9fa84a76062b82e6fa02a8/pkgs/by-name/pr/proton-drive-cli/package.nix#L65) but now I will put it inside the existing `passthru` block for better styling.
