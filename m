From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 15:34:33 +0000
Message-ID: <537167.rc3507221532@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501712659@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501712659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3507221532
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -1,38 +1,85 @@
> [...]
> +#
> +# Breaking down the socket path into its component pieces:
> +#
> +# /home/runner/work/_temp/nixos-rebuild.aw8hzmq7/ssh-ea7c10de83787b1dec3f06ef20ee26b38c6bb0a5.x9MDykk4gmASsl3R
> +# |-------------- TMPDIR ----------------------|^|----------------- ssh-%C -----------------||---------------|
> +#                                               |                                                   |
> +#                                  Don't forget about this path                         SSH_CONTROL_PATH_SUFFIX_LENGTH
> +#                                     separator character!

Fair. I've removed the "We don't have a ton of space" comment. The overall comment still reads just fine without it.

I did intentionally point out that path separator as it's easy to miss, or think it's a typo in the ASCII art. I've reworded the comment to a less colorful sentence: "Note the path separator character.".

Marking this resolved just to keep the PR looking clean, but feel free to reopen or file a new issue if you want more changes.
