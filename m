From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin: migrate source releases from `apple-sdk` to `darwin`
Date: Sat, 11 Apr 2026 15:18:58 +0000
Message-ID: <508474.rc3068201502@nixpkgs.nixlore.dev>
In-Reply-To: <508474.patch.b00e2f3bc505@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev> <508474.patch.b00e2f3bc505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474#discussion_r3068201502
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sourceRelease/default.nix b/pkgs/os-specific/darwin/sourceRelease/default.nix
> @@ -0,0 +1,25 @@
> +# Returns the raw source from apple-oss-distributions repo.

This is a pre‐existing thing, so it’s not a blocker, but: `sourceRelease "foo"` used in two places is going to eval the entire derivation twice. I think it’d be better to have e.g. `darwin.source-releases.xnu`, mapped from the lock file a single time, which will cache better.
