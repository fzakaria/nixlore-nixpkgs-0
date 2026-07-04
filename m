From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Sat, 04 Jul 2026 14:21:48 +0000
Message-ID: <519655.r4629709578@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#pullrequestreview-4629709578
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the massive delay, I have been busy for the past few weeks and didn't have time to sit down and take a meaningful look at this PR. Rest assured I didn't forget, it has been sitting in my inbox this entire time :)

I tested this locally and it seems to work great! Thanks! I like the approach, but I'd like to see a small change, if possible:

I'd prefer if non-secret settings were just placed into the unit's `Environment=` instead of going into a file that's dynamically generated. This also makes it easier to override them using `systemctl edit --runtime` if needed. This also removes the need to manually escape them.

Additionally, now that I think about this, we don't even need the file? Can't we just e.g., `export DYNACONF_auth__apikey="$(<$CREDENTIALS_DIRECTORY/auth.apikey)"` in `ExecStart`? This also solves escaping of credentials. (ps: `serviceConfig.ExecStart` should definitely be replaced with `script`; EDIT: related to https://github.com/NixOS/nixpkgs/pull/466063)

Thanks for all your work! Can't wait to get this merged
