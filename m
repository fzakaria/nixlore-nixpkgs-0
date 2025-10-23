From: "carlostome" <carlostome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Thu, 23 Oct 2025 07:57:59 +0000
Message-ID: <452961.c3435619873@nixpkgs.nixlore.dev>
In-Reply-To: <452961@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#issuecomment-3435619873
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the actual contract that whatever replaces `agda` needs to fulfill what it does, even if it uses a different name?

To answer this propertly we would have to define first "what (agda) does". For the change I'm proposing I have two cases in mind where one can be argued to fulfill what agda does and the other clearly does not but still can benefit from the agda nixpkgs infrastructure (`mkDerivation`, `withPackages`):

- Case 1: A backend for Agda that is fully compatible with all Agda libraries present in nixpkgs. 
- Case 2: A backend like `agda2hs` that is not compatible with the Agda libraries in nixpkgs.

> In other words, if `agda2hs` is used, the trivial derivation that makes it symlink to the `$out/bin/agda` name would _also_ work for your purposes, as I understand it.

There is a small subtlety here. Agda backends "know" the name of their executable and use this for example with `agda --emacs-mode setup`. So for instance if we were to use this to drop in a nix shell and use emacs with agda mode then the executable will not be found in the path.
