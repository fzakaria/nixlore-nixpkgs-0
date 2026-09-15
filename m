From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: rename from fastpotify; 0.7.1 -> 0.10.1
Date: Tue, 15 Sep 2026 09:09:53 +0000
Message-ID: <563375.rc4013935071@nixpkgs.nixlore.dev>
In-Reply-To: <563375.patch.2f7be34a2190@nixpkgs.nixlore.dev>
References: <563375@nixpkgs.nixlore.dev> <563375.patch.2f7be34a2190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563375#discussion_r4013935071
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
> @@ -0,0 +1,120 @@
> +{

@vidhanio Thanks for doing this rename + bump, and for the extra work on macOS packaging!

One thing I noticed: this PR removes pkgs/by-name/fa/fastpotify but doesn't add a backwards-compat alias in pkgs/top-level/aliases.nix. Per pkgs/README.md's rename/removal convention, we should keep the old attribute name resolvable (with a deprecation warning) instead of just letting it disappear — otherwise anyone with pkgs.fastpotify in their config gets a hard "attribute missing" error instead of a helpful pointer to the new name.

Suggested addition (alphabetically placed, warnAlias form used for recent renames like _86Box/fastfetchMinimal):

`fastpotify = warnAlias "'fastpotify' has been renamed to 'spotifast'" spotifast; # Added 2026-09-15`
