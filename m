From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-highlight: rename from sourceHighlight, enable structuredAttrs
Date: Thu, 12 Feb 2026 06:08:02 +0000
Message-ID: <489656.rc2796936189@nixpkgs.nixlore.dev>
In-Reply-To: <489656.patch.e9621c0182de@nixpkgs.nixlore.dev>
References: <489656@nixpkgs.nixlore.dev> <489656.patch.e9621c0182de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489656#discussion_r2796936189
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

I prefer a more graceful deprecation:

1. Add non-warning alias on nixpkgs-unstable.
2. Wait until the stable release and make warning alias on nixpkgs-unstable.
3. Wait until next release and make it throw.

Step 2 and 3 can be squashed, but to support mixed stable/unstable users, I find that step 1 is important to me.
