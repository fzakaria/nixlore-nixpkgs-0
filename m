From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Sat, 29 Nov 2025 17:39:24 +0000
Message-ID: <465906.r3520771478@nixpkgs.nixlore.dev>
In-Reply-To: <465906@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#pullrequestreview-3520771478
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is generally a bad idea.

You can only sensible allocated UIDs impurely, i.e. when the system is running because you always need to have the state of the password files (i.e. from users changing between generations).

The only situation where this mode is acceptable is if you never change users during the entire lifetime of the system, i.e. when you do not switch generations but delete and re-create the entire image for an update.

Otherwise it's potentially dangerous because of UID/GID re-use. Please see [this part of the Userborn readme](https://github.com/nikstur/userborn?tab=readme-ov-file#nondestructivity) for an example of why UID/GID re-use is bad.

If you're thinking of the acceptable use-case describe above, we need to make this very clear and point out the pitfalls in the docs. I'd also prefer if this mode was called `static` because `baked` is not very descriptive IMO.
