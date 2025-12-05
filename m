From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:43:50 +0000
Message-ID: <458502.c3617209115@nixpkgs.nixlore.dev>
In-Reply-To: <458502@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#issuecomment-3617209115
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a new version of this pull request with the following changes:

- I realized that there was a significant problem with the way that `escapePythonBytes` worked so I added a new commit that’s named “lib.strings.escapePythonBytes: avoid many unnecessary escape sequences”. That commit explains what the problem was and fixes it.

- In `lib/strings.nix`, I replaced `builtins.unsafeDiscardStringContext` with `unsafeDiscardStringContext`. This change makes the code in `lib/strings.nix` more consistent. All of the other places in `lib/strings.nix` that called that function wrote `unsafeDiscardStringContext` instead of `builtins.unsafeDiscardStringContext`.

- Similarly, I replaced `lib.strings.addContextFrom` with `addContextFrom` in that same file. This change makes the code in `lib/strings.nix` more consistent. All of the other places in `lib/strings.nix` that called that function wrote `addContextFrom` instead of `lib.strings.addContextFrom`.

- I incorporated some of the feedback from some of the review comments into this pull request.
