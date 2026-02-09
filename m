From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: Reduce the amount of attrs inherited in derivation builders to improve file positioning
Date: Mon, 09 Feb 2026 21:30:58 +0000
Message-ID: <488794.c3873970106@nixpkgs.nixlore.dev>
In-Reply-To: <488794@nixpkgs.nixlore.dev>
References: <488794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488794#issuecomment-3873970106
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That may be enough? Reading through how meta.position is used, I don't think inheriting `meta.position` actually does anything. It just looks at the `pos` attr in the attrset it is passed, which is usually filled in the `mkDerivation` machinery. It may be more damaging to inherit `meta.description` because of how it works on the backend.
