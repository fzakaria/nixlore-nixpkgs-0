From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:53:44 +0000
Message-ID: <459543.rc2505249122@nixpkgs.nixlore.dev>
In-Reply-To: <459543.patch.bb6ef1f994f2@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.patch.bb6ef1f994f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505249122
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -249,6 +249,46 @@ Code to be executed on a peripheral device or embedded controller, built by a th
>  
>  Code to run on a VM interpreter or JIT compiled into bytecode by a third party. This includes packages which download Java `.jar` files from another source.
>  
> +## Types {#sec-meta-type}
> +
> +As derivations are synonymous with packages in nixpkgs, it is difficult to determine what kind of package a derivation is. To solve this, the `type` attribute exists.
> +

Since this is following the semantics of an external spec, this should refer to the spec rather than reword in an incomplete manner parts of it.

For example, (reading too much in the exact words) going from just the description of `container`:

> > `lib.packageTypes.container`  
> > which contains a runtime environment
> 
> Is the `jre` (*Java Runtime Environment*) derivation a `container`?
> 
> > usually closures are defined as a container
> 
> This may need a bit of expansion: what do you mean by "closures" here? After all, every derivation technically is a closure, no?

Note that since I'm already quite familiar with the topic, *I* understand what was intended. This was written to illustrate how it *could* be interpreted.

Instead, referring to the upstream documentation first, and documenting specific usage would help the reader.

I.e.

>
> As CycloneDX was not authored with the semantics of Nix and Nixpkgs in mind, some derivations may not map as expected to the CycloneDX types.
>
> ### Closure data (`closureInfo`)
>
> Usually, arbitrary closures that are intended to be used by further derivations are defined as `lib.packageTypes.container`.

(Assuming that this interpretation is accurate...)
