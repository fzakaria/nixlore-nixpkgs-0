From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Mon, 20 Apr 2026 03:05:05 +0000
Message-ID: <509450.rc3108047650@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107553226@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107553226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3108047650
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,94 @@ rec {
> [...]
> +    simplest thing to do is to have NixOS systems with a `system.stateVersion`
> +    older than 26.05 use the old location for the data, and have newer systems
> +    use the new location.
> +
> +    This function defines an int-valued option that increments for each such
> +    change. In the above example, on systems where `system.stateVersion` is
> +    older than 26.05, the default value of this option will be 0. On newer
> +    systems, the default value will be 1.

> 1. I'm less against people getting the upgrade itch than you. After all, if the new state wasn't in at least some way better, why did we make the change at all?

Someone on Discourse mentioned wanting to do a `stateVersion` upgrade to address an incompatibility between two different modules, which is one logical reason to migrate. In their case, one of the involved modules raised a warning. In the absence of that warning, users would probably be just fine ignoring the migration.

> 2\. I'm puzzled by the idea that wanting to know the latest module version is something to be discouraged: if I'm trying to run a config with no global `system.stateVersion`, I need to fill in all my module-specific versions, right? And when I'm adding a new module I claim it's not important for me to look at migration tables (yet), so helping me skip that step seems fine.

Ah, I didn't understand that you were thinking about the no `system.stateVersion` case already. I can see your point; it would be easier for users to dump the current release version in those options than to have to look up in the documentation which number to use. On balance, I still prefer the integers; I think version numbers may win at the point of adopting a module for the first time in a config (*if* we fully abandon `system.stateVersion`, which is not something on my personal roadmap, but is a possible end state worth considering), but integers win at all other times.

> 3\. I agree specifying migrations is good and not automatable, but I would rather have module-local `stateVersion` and no migrations, than no module-local `stateVersion`. My hope is that not insisting on all migrations specified gets rid of `system.stateVersion` sooner, which seems worth it to me.

We're talking about a few dozen modules here; I expect I can solo most if not all of them within the next release cycle. Getting people on board with the plan is going to be the time-consuming part, not writing about one paragraph of documentation per module. Maybe it goes slightly slower to ask module maintainers to review the migration instructions than it would otherwise; but on the other hand, I can point to improving documentation as a secondary goal of this campaign, and that may get more people on board than would otherwise be excited by a relatively thin abstraction over a concept that many would rather just disappear altogether, if only we could agree on how to replace it. Standard political move, in other words: one bill pleasing multiple constituencies may be slower to write but faster to pass, and more efficient overall. (This isn't a democracy exactly so the analogy isn't very load-bearing, but general sentiment among contributors does play a role in how quickly decisions get made.)
