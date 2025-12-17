From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: add --preserve-origin feature, add test
Date: Wed, 17 Dec 2025 20:54:56 +0000
Message-ID: <471666.c3667121382@nixpkgs.nixlore.dev>
In-Reply-To: <471666@nixpkgs.nixlore.dev>
References: <471666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471666#issuecomment-3667121382
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you also notice `appendRunpaths = [ "$ORIGIN" ]` used someplaces in the tree? Which approach do you find more preferable?

On December 17, 2025 3:09:17 PM UTC, Florian Klink ***@***.***> wrote:
>flokli left a comment (NixOS/nixpkgs#471666)
>
>> I am unconvinced because the main goal is to avoid self-references, which is not a big deal AFAIU, but the spirit of autopatchelf is to adapt to most use cases, and if you see a need for it, I am happy to oblige :-). Especially given it's opt-in and well tested.
>> 
>> Out of curiosity, what is your use-case for removing self-references ?
>
>The main motivation for the autopatchelf feature itself was not the removal of self-references, but relocatability of produced autopatchelf-ed artifacts (when moved somewhere outside the nix store).
>
>The removal of self-references is just another consequence, but while writing the tests I figured it's a nicer motivation for nixpkgs, as self-references are annoying for an intensional store.
>
