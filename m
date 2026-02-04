From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starsector: discussion about settings.json
Date: Wed, 04 Feb 2026 03:50:51 +0000
Message-ID: <486751.c3845088367@nixpkgs.nixlore.dev>
In-Reply-To: <486751@nixpkgs.nixlore.dev>
References: <486751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486751#issuecomment-3845088367
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the answers @SigmaSquadron !

> Looks like builtins.toJSON does support floats.

What I meant specifically was the usage of the 'f' suffix such as in `"luddicPathSleeperCellsBase":0.05f,`.

> After we write to a file in a derivation, we can no longer parse its contents with Nix

I did not understand what you mean by this, do you mean my usage of `runCommandLocal`? Yeah, that was just for testing, I just instantly read the file again in the following block of code, it was not supposed to be any merge-ready code, but just to test it.

> Or actually, maybe not. Some options have float values but they aren't decimals.

Yeah, some of the options in the `settings.json` file do have proper JSON decimals (`"foo": 0.5,`), others are strings (`"bar": "0.5"`) and some use the 'f' suffix (`"foo": 0.5f`). If it were only the first two cases, it would be no problem as the user would just need to mind the type when overriding some option, but that last one just breaks the parsing.

Starsector is a Java program, I wonder if they use some java ecosystem JSON parsing library that supports this kind of stuff? This would be great as it would allow us to just use this library to maybe parse the JSON. 

> If we want to merge new options with the existing default config, we can remove the float notation from the default config, merge it with jq and re-add the float notation.

This is the other way I was also thinking about, but the obvious trouble is that we would need to memorise which fields use the suffix and which are just plain numbers.
