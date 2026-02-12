From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-highlight: rename from sourceHighlight, enable structuredAttrs
Date: Thu, 12 Feb 2026 09:29:48 +0000
Message-ID: <489656.rc2797761359@nixpkgs.nixlore.dev>
In-Reply-To: <489656.rc2796936189@nixpkgs.nixlore.dev>
References: <489656@nixpkgs.nixlore.dev> <489656.rc2796936189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489656#discussion_r2797761359
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1762,6 +1749,7 @@ mapAliases {
>    sourceHanSerifPackages.korean = throw "'sourceHanSerifPackages.korean' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
>    sourceHanSerifPackages.simplified-chinese = throw "'sourceHanSerifPackages.simplified-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
>    sourceHanSerifPackages.traditional-chinese = throw "'sourceHanSerifPackages.traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
> +  sourceHighlight = warnAlias "'sourceHighlight' has been renamed to 'source-highlight'" source-highlight; # Added 2026-02-12

> Using a package with a warnAlias is supported, you only get a warning, which isn't the end of the world.

Right, but then I have to live with the warning until the next stable release. (And these warnings quickly accumulate; it's not just about this single one over the 6 months between releases.) Alternatively, I have to implement conditionals in my config, with reminders to remove them after the next stable release.

Warnings should be actionable, and skipping step 1 makes it needlessly difficult for people who run stable + unstable.

If you want to speed up the process, how about implement step 1 and backport it to the stable release? And after it hits the channels, add the "warning alias" on unstable?

I didn't understand the point about "strips the context of the alias"; both warnings/errors seem fine to me.
