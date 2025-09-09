From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-tools: added meta.mainProgram to dockerTools.streamLayeredImage
Date: Tue, 09 Sep 2025 07:03:09 +0000
Message-ID: <439374.c3269176472@nixpkgs.nixlore.dev>
In-Reply-To: <439374@nixpkgs.nixlore.dev>
References: <439374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439374#issuecomment-3269176472
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the layout of the output for all external callers, which is rather significant for this outward facing interface.
I doubt that this is worth changing, but if it is, we can do it with care.

Specifically, we could incorporate this change into a next-gen version of this function, potentially along with other changes that require attention.
This way, we can provide an informative deprecation warning; a reasonable migration path instead of sudden breakage without a hint as to what the user did wrong (which arguably they didn't).

My preferred solution would be to instead develop this alternative, which is a general solution that works for all outputs that are scripts outside `bin`:
- https://github.com/NixOS/nixpkgs/pull/173675
