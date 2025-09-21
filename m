From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Sun, 21 Sep 2025 19:54:51 +0000
Message-ID: <443828.c3316227021@nixpkgs.nixlore.dev>
In-Reply-To: <443828@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#issuecomment-3316227021
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now this doesn't even build. It fails when trying to fetch the source with the wrong tag name. I'm a bit confused because you said you tested it. Maybe you tested a different version of the code than what you committed? Please make sure the package in the pull request works.

This is strange, I tested (and tried again after your message to double-check) on the same code as what you reviewed. The only explanation I can come up with is the following: I already had something matching the hash in my cache because I already built the package in another context (see https://github.com/OCamlPro/owi/blob/a0b11f9463a7f9dc8dd84f15405dd197b8fdc9ba/shell.nix#L6-L21 ). Do you think it can explain why it worked for me? If so, maybe the command in the documentation (`nix-build -A mdbook-tabs`) could be changed so that it does not use the user's cache?

> Also, the repository seems to include two programs. I don't see how this package would build one but not the other. I would suggest either making sure only mdbook-tabs is built, or renaming this package to mdbook-plugins like the upstream repository to reflect the fact that it includes both programs.

Yes, this is what I was explaining [here](https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2358282138). Unfortunately I am not a Rust developer, I only happen to use this project, thus I do not know how to build only one of them using Cargo (and even less with Nix). Do you know how I could achieve this? It would also seem strange to me to package this as `mdbook-plugins` because it is the name of the upstream repository but there is no crate or executable with this name, and I expect people looking for `mdbook-tabs` or `mdbook-trunk` to be confused if the package is named `mdbook-plugins`.
