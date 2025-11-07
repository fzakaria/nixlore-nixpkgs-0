From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 20:01:11 +0000
Message-ID: <459543.rc2505277221@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505173369@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505173369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505277221
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/package-types.nix b/lib/package-types.nix
> @@ -0,0 +1,12 @@
> [...]
> +  "library"
> +  "container"
> +  "operating-system"
> +  "device-driver"
> +  "firmware"
> +  "file"
> +  "data"
> +] lib.id

> > If it needs to match a given list, it should be documented as such.
> 
> There's nixpkgs docs which were included
> 

That's not what I mean. I know there is additions to the Nixpkgs documentation.

What's missing (in the PR) is proper attribution that this list is ***tied*** to a standard elsewhere.

> > It probably also should be changed to something like `cycloneDXComponentType` then.
> 
> I don't think that's good because readability, but also I was basing it on the CycloneDX component type. I don't want to have things strictly for 1 SBOM type and I don't want attributes for specific SBOM types. I only based it on the CycloneDX component type because that's a common SBOM format, I've used it before, and the names make sense.

So there's no issues later down the lines for further types better representing the semantics of Nixpkgs to be added?

Because if the motivation is *“improving nixpkgs to make SBOMs better”*, then it looks like this data would be consumed further down the line by external tools *or* that this will be an internal state for further additions in Nixpkgs.

Either way this goes, it needs to be clear between those two choices:

 - This is a list *made for Nixpkgs-flavoured SBOMs*
 - This is a list for *supporting an existing SBOM standard*

I don't have much of an opinion in either option, but it can't be vague, as whichever semantics this encodes, if it's not clearly laid out, it will be misused.
