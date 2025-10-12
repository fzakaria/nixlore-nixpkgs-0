From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 13:47:57 +0000
Message-ID: <451168.rc2424091378@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2424091378
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
> @@ -3,7 +3,7 @@
>  # access to the GitHub API. This means that it should not evaluate user input in
>  # a way that allows code injection.
>  
> -name: Labels
> +name: Bot

> full disclosure: I came up with "lifecycle" as well and @emilazy liked it better.

Noooo! It’s all my idea and everyone loves it! :)

This is quickly heading into extreme bikeshedding territory so I don’t want to waste more time on it than we already have in the absence of an existence proof of a name everyone likes more. But FWIW my 2¢:

* I don’t associate the nixpkgs-ci account adjusting labels with the word “bot” at all. I only thought of the merge bot when seeing this – and of course those are two separate names, actually. Labels being adjusted by a job called “Bot” isn’t intuitive to me. I’d think of “CI” first, but of course that’s not a great name for a CI job.

* Maybe the problem is just that the things are grouped by an *implementation detail* (they need an “actual account” of some kind to mutate things) rather than any common theme – adding rebuild labels feels like an eval thing, totally separate from a merge decision. So we may not be able to come up with a name that is . “Process”, “Handle”, and “Finalise” are potential options that are generic enough to not feel confusing. Maybe there is a nice less generic name that specifically focuses on the *taking action* or *mutating* aspect? “Execute”, “Enact”, “Actualise”, “Realise” (confusing, already a Nix term), “Operationalise”, “Effectuate”, “Act”, “Complete”?

Anyway, none of this is blocking. I think the end result is more confusing than the status quo but I don’t know what would be clearly better. Feel free to ignore this :)
