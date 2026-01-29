From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Thu, 29 Jan 2026 16:00:32 +0000
Message-ID: <484013.c3818606101@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3818606101
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More insights:

- I've also played around with `stress`, it doesn't seem to make the build fail
- SSH'ing into a job with a failed build and running the build again seems to always succeed afterwards
- The derivation logs don't appear to show anything weird
- Removing the https://github.com/wimpysworld/nothing-but-nix step from the workflow appears to fix the issue and yield the correct hash 🤔 I know it does some stuff with btrfs and partitions, so _maybe_ that's related? https://github.com/wimpysworld/nothing-but-nix/blob/dd6ef566962bfa4656301706035da97ebbe90e9b/action.yml#L165-L172
	- The hash inconsistency still happens even in the mode where `nothing-but-nix` doesn't delete anything, so could certainly be btrfs-releated
	- ```
	  runner@runnervmkj6or:~/work/dotfiles/dotfiles$ btrfs version
      btrfs-progs v6.6.3
      ```

I'll look a bit further into the btrfs configuration and see if anything odd stands out.
