From: "brubsby" <brubsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pfgw: init at 4.1.5
Date: Sat, 20 Dec 2025 13:47:47 +0000
Message-ID: <472590.c3677835054@nixpkgs.nixlore.dev>
In-Reply-To: <472590@nixpkgs.nixlore.dev>
References: <472590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472590#issuecomment-3677835054
X-GitHub-Login: brubsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commits from the maintainer should be included.
Not sure what you mean by this.

I was told "You will also need to squash all of your commits such that you only have one commit for adding yourself to maintainers and one for adding the package." In another PR so I squashed the commits into one for each package here. Is that incorrect?

> The update script here is inadequate; existing tools should be fully utilized, and the code should be simple and flexible. Perhaps temporarily removing the update script would be better. 

I agree that the update scripts aren't extremely simple or flexible, but as far as I can tell gwnum's source distribution structure isn't conducive to existing tools. As well, checking pfgw's source for the required version of gwnum also doesn't seem like something possible to do with existing update tooling. I'd love to be proven wrong though if you have specifics.

I would think complicated and functional would win out, especially as it would reduce work of future maintainers (though I will be the maintainer for these), and if it's too complicated and not working they can just delete it.

> Regarding nix files, such as how to use `substituteInPlace` and how to write `installPhase`, our documentation has some basic requirements; you should read `doc/stdenv/stdenv.chapter.md` document.

I can make the `substituteInPlace` use --replace-fail and add `runHook preInstall` and `runHook postInstall` to `installPhase`, but if that's not what you want me to change, you're going to have to be more specific than "Go read a ~1700 line document".
