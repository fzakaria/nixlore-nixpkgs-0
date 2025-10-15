From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reserve a top-level "alt" attrset for overlaying onto
Date: Wed, 15 Oct 2025 17:49:35 +0000
Message-ID: <452282.r3341626204@nixpkgs.nixlore.dev>
In-Reply-To: <452282@nixpkgs.nixlore.dev>
References: <452282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452282#pullrequestreview-3341626204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not convinced we're going to want to do this. This blocks a perfectly valid package name, for no good reason - or at least I can't see it, yet. Instead of adding more special stuff to `pkgs`, I think it would be better to remove. Ideally, `pkgs` would *only* contain packages.

Some questions:
- Which problem are you trying to solve exactly? You listed a few, but clearly this is not solving all of them:
  - "evaluation overhead": How is this going to help with evaluation?
  - "lack of conventions for composition": I don't see how this introduces any more conventions - overlays are free to add anything they want to `alt`, so the same problems will persist, right?
  - "naming clashes": you'd have the same thing inside `alt` with multiple overlays.
  - "no indication of which packages are original and which are overlayed": Once the package is used via `alt`, this information is also not present anymore, at least not for code referring to that package. So who exactly has that indication to tell the difference? The reader of the source code? There are probably better ways for that case.
- Why is it important to know whether a package is coming from Nixpkgs or an overlay? What could you do with that information?
- Why does this problem only exist at the top-level package set and not on nested package sets like `python3Packages` for example?
- I have no idea what "political decentralization" means here?
- What is "it" in "Wait for it to get into Nixpkgs"?
- Forking? Flakes? Instead of an `alt` top-level attribute? I sure must be missing something about this, and why a fork or flakes would be a suitable replacement.

---

TLDR: This needs a much better motivation. I don't think we'll want to do this.
