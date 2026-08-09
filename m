From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.18 -> 0.12.1
Date: Sun, 09 Aug 2026 06:29:41 +0000
Message-ID: <550339.c5230159740@nixpkgs.nixlore.dev>
In-Reply-To: <550339@nixpkgs.nixlore.dev>
References: <550339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550339#issuecomment-5230159740
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the PR. The update slipped through the cracks as the update bot didn't open one.
> 
> Can I ask why this happened? Just curious.

The [Nixpkgs update bot](https://github.com/nix-community/nixpkgs-update) (@r-ryantm) periodically updates packages and opens a PR when that's successful. However, when a package fails to update for any reason, a PR isn't opened and as a maintainer there isn't really any way to be notified of this (that I know of).

If we examine the [readest update logs](https://nixpkgs-update-logs.nix-community.org/readest), we can see that the last update attempt was in [2026-08-05](https://nixpkgs-update-logs.nix-community.org/readest/2026-08-05.log), where it succeeded to bump the hashes, but the build failed because of `upload-sourcemaps`. When this sort of thing happens, we'd open a manual PR like the one here to also patch the source and make the build work.

> Also, if I were to package readest for nix upstream, would just copy-and-pasting the nixpkgs derivation (with some changes obv) work?

Do you mean upstream the derivation to [Readest](https://github.com/readest/readest)?

Unless upstream is using a very outdated Nixpkgs version, I think that would be quite enough. Also, if you need to update that derivation in the future you can either wait for us to do so here and copy-paste again, or you can use [`nix-update`](https://github.com/Mic92/nix-update), if it's a simple version bump.

Although, now that I think about it if you were to add this to the Readest repo it wouldn't make much sense to pin the version, since you'd want to be using the development branch (see [how yazi does it](https://github.com/sxyazi/yazi/blob/9d5541d627bc65bbabae6f8b354db6af84b534f0/nix/yazi-unwrapped.nix#L14-L24)).
