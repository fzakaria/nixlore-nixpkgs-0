From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Wed, 12 Aug 2026 15:11:24 +0000
Message-ID: <534339.c5268690007@nixpkgs.nixlore.dev>
In-Reply-To: <534339@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#issuecomment-5268690007
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've been aware of this PR, and exchanged some messages with @fzakaria about it (but then didn't end up trying to solve this in the one PR to keep the scope small).

If I'm not totally wrong, the only thing preventing the logic landed in https://github.com/NixOS/nixpkgs/pull/551485 from also being usable for the "relativizing towards store dir" would be to add a flag to extend the `for containing_path in paths_to_patch` loop.

This would then cause `auto_patchelf_file` to be called with )an)other path(s) as `containing_path` (`--extra-relativize-rpath-path[s]` maybe?). Then the setup hook could pass this with it set to `${builtins.storeDir}`.

I'd personally prefer this approach over adding somewhat redundant logic, and making auto-patchelf read env vars on its own.
`auto-patchelf` doesn't only run inside the build sandbox, so it shouldn't assume to be run inside of it, and the env var to be present.
