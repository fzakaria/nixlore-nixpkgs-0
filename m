From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygame: rename to pygame-original, point to pygame-ce for Python >= 3.14
Date: Sat, 03 Jan 2026 10:01:35 +0000
Message-ID: <475917.c3706940043@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917#issuecomment-3706940043
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good enough approach for the leaf packages, but propagating pygame-ce in `python3Packages` will cause collisions in downstream environments where both pygame and pygame-ce get propagated into.

Considering [general py3.14 issues has been known upstream for a long while](https://github.com/pygame/pygame/issues/4627), perhaps it makes sense to switch over to the more actively maintained pygame-ce as the default for >=python314Packages? I'd love a go-ahead from @mweinelt
