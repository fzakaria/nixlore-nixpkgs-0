From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: revise line in Fixed-point arguments of `mkDerivation`
Date: Sun, 08 Feb 2026 10:12:36 +0000
Message-ID: <488263.c3866893667@nixpkgs.nixlore.dev>
In-Reply-To: <488263@nixpkgs.nixlore.dev>
References: <488263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488263#issuecomment-3866893667
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not *totally* confident that "it will call the function with said functions body (the attribute set) as the argument" is the best way to put it.
For the reader, it says exactly what they need to know, but it *technically* isn't 100% correct. Using terminology detailed in the `mkDerivation` description, it is more proper say that the "resulting package attribute set" is what is provided as the argument. However that is a bit more confusing to the reader, while "it will call the function with said functions body (the attribute set) as the argument" is quite foolproof to a newbie.

I have entertained several alternatives, it was discussed in the [#users:nixos.org](https://matrix.to/#/!6oudZq5zJjAyrxL2uY:0upti.me/$S-jm9kyF8pZIxgGL1HhyrxDa0psdfhs5luR4Zdlv3og?via=laas.fr&via=matrix.org&via=node.marinchik.ink). Here are all the options I thought about:
```
# The original. Notice the "it will receive as its argument the final arguments" part.
If you pass a function to `mkDerivation`, it will receive as its argument the final arguments, including the overrides when reinvoked via `overrideAttrs`. For example:
# Explains what *happens*, rather than what it means to the reader.
If you pass a function to `mkDerivation`, it will call the function with the function body as the argument, including the overrides when reinvoked via `overrideAttrs`. For example:
# Mirrors terminology from the description of the `mkDerivation` function.
If you pass a function to `mkDerivation`, the argument will be a reference to the resulting package attribute set, including the overrides when reinvoked via `overrideAttrs`. For example:
# A bit of a mix of the previous but a bit more of what it means to the reader.
If you pass a function to `mkDerivation`, the argument will be a reference to the function body (the package attribute set), including the overrides when reinvoked via `overrideAttrs`. For example:
# Strictly what it means to the reader.
If you pass a function to `mkDerivation`, the argument will be a reference to the set, including the overrides when reinvoked via `overrideAttrs`. For example:
# The first proposal, but revised to idiot-proof, plus a slight verbiage change.
If you pass a function to `mkDerivation`, it will call the function with said functions body (the attribute set) as the argument, including the overrides when reinvoked via `overrideAttrs`. For example:
```
The final version in the list is the version I went with, at least for now.
It is a possibility I may rework it to instead be the second proposal given similar changes as the final one was in relation to the first proposal.
