From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uradvd: wrong pname is exported in packages.json.br
Date: Mon, 06 Oct 2025 09:19:16 +0000
Message-ID: <446641.c3370663333@nixpkgs.nixlore.dev>
In-Reply-To: <446641@nixpkgs.nixlore.dev>
References: <446641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446641#issuecomment-3370663333
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant Good morning :)
While the letter is definitely the problem, it appears to be a mere symptom of the current splitting practice taking place.

The report does provide the fields `pname` and `version` while it apparently has only access to `name` and splits it on a best effort basis.

As I won't be able to change upstreams (disputable) version scheme, I'm looking for the proper solution in nix, making `pname` and `version` really available in the report generation as suggested by @davidak in https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-893905237:


> The last open PR was merged.
> 
> Now we can wait until it is merged from staging to master ([status](https://nixpk.gs/pr-tracker.html?pr=132359)) and then check if anything is left.
> 
> Then Nix can get changed to actually use this values, e.g. for the `packages.json` which is used by Repology.
> 
> Thanks to everyone involved!
> 
> @davidak I think I hit exactly this in a recent packaging effort of mine.
> How would you suggest to procede with a PR solving #446641?
> 
> I think the most straight forward thing to do would be using pname and version instead of splitting them from name, in case they are available?
>  

 _Originally posted by @AiyionPrime in [#103997](https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-3341853768)_


I'm new to nix, so I'll need some context in where to start digging, or why not to do so in the first place.
