From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Wed, 15 Jul 2026 15:00:23 +0000
Message-ID: <541155.c4982059908@nixpkgs.nixlore.dev>
In-Reply-To: <541155@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#issuecomment-4982059908
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to clarify that Sage consists of two things: (1) Sage the mathematical software itself, and (2) "Sage-the-distro", a way to build dependencies from scratch that allows Sage to run on distributions that don't package it. We are a distro ourselves, and so we shouldn't copy Sage-the-distro decisions blindly, and I believe we should ignore them whenever possible. Especially in this case, where the rationale given in Sage-the-distro was "we still support gcc 4.8", given back in 2016. I would be interested in knowing of any other distro that copies this flag from Sage upstream.

That being said, if Sage itself doesn't use NTL threads, I'm not going to insist on it; we can always re-enable threads if https://github.com/sagemath/sage/issues/27764 or https://github.com/sagemath/sage/issues/29267 get traction upstream.
