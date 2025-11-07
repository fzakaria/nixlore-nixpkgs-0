From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 20:05:09 +0000
Message-ID: <459543.rc2505292060@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505173369@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505173369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505292060
X-GitHub-Login: RossComputerGuy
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

> That's not what I mean. I know there is additions to the Nixpkgs documentation.
> 
> What's missing (in the PR) is proper attribution that this list is _**tied**_ to a standard elsewhere.

I'm not sure why that's important.

> So there's no issues later down the lines for further types better representing the semantics of Nixpkgs to be added?

What further types would be needed? The idea is this is a general category of what's inside the derivation.



> Because if the motivation is _“improving nixpkgs to make SBOMs better”_, then it looks like this data would be consumed further down the line by external tools _or_ that this will be an internal state for further additions in Nixpkgs.
> 
> Either way this goes, it needs to be clear between those two choices:
> 
>     * This is a list _made for Nixpkgs-flavoured SBOMs_
> 
>     * This is a list for _supporting an existing SBOM standard_
> 
> 
> I don't have much of an opinion in either option, but it can't be vague, as whichever semantics this encodes, if it's not clearly laid out, it will be misused.

The idea is to provide a general set of metadata that isn't tailored to a particular SBOM format that provides extensive information of what the package actually is.
