From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Tue, 05 May 2026 15:55:10 +0000
Message-ID: <516228.c4380902147@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4380902147
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to explain that I found the issue.

In my `nixfigs-common` Nix daemon configuration, I tested with Determinate Nix, and Vanilla Nix. The issue persisted.

However, the `sandbox` attribute was set by the OR boolean result of my two helper functions, that determine if the system is running on a foreign disto, or is NixOS. For some reason, this was returning `false`. I've had this bug for the last two years (at an estimate), and it seems the sandbox has been disabled for that time. I didn't realise until I checked `/etc/nix/nix.conf`.

I also note the build worked when it used `nixbuild.net`, which presumably has the sandbox enabled. Upon running on my work laptop, it failed, as it doesn't use remote builders.

I'm in the process of refactoring my NixOS config, so this has been a useful learning experience!

I set `sandbox = true;`, and rebuilt. Now ZFS builds perfectly, so it was my config all along.

I want to apologise for the noise, and will close the linked issue too with a link to this comment.

Thank you for your help and insight on helping me debug this failure.
