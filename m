From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:53:29 +0000
Message-ID: <442066.rc2366287061@nixpkgs.nixlore.dev>
In-Reply-To: <442066.rc2366272636@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.rc2366272636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366287061
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -365,6 +378,35 @@ rec {
> [...]
> +    assert type == "alias";
> +    if release == null then
> +      self.${package}
> +    else if release != currentRelease then
> +      if package == null then
> +        abort "Throw for '${name}' was added in ${release}. The alias must now be removed."
> +      else
> +        abort "Warning for '${name}' was added in ${release}. The alias must now be converted to a throw."

I consider Nixpkgs versions mostly freeform, so we can only say "still matches the current release" or "was added in a previous release".

Now, if we don't want to stick with these forever, then we need *two* points where things change:
- One from alias+warning to error
- One removing the error

If we only have one piece of information, we can't identify both.

To be able to identify both, we must put "structure" into the Nixpkgs version, too. Aka we must give it a semantic meaning, saying "25.11" is "25.05 + 1" and "26.05" is "25.05 + 2". We *can* do that, but I'm not sure if and how, yet.
