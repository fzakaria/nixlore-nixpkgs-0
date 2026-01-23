From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 11:24:41 +0000
Message-ID: <478109.rc2720816875@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.8615a25cbece@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.8615a25cbece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720816875
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -20,22 +24,22 @@ let
> [...]
> +  nodesAndContainers =
> +    let
> +      nodeNames = lib.attrNames nodes;
> +      containerNames = lib.attrNames containers;
> +      conflictingNames = lib.intersectLists nodeNames containerNames;
> +      message = "`nodes` and `containers` must have unique names. Conflicting names: ${lib.concatStringsSep " " conflictingNames}";
> +    in
> +    lib.throwIfNot (builtins.length conflictingNames == 0) message (nodes // containers);

If we're having this code-path twice: maybe add a read-only+internal option "allNodes" (or a better name if you find any) to the test-driver module?

Also, I think we're expecting at most 255 nodes in total, no?

EDIT: alternatively, you could also cherry-pick https://github.com/NixOS/nixpkgs/pull/453305/commits/75cd40122d6d8eac729d05338153e311a83d5098 from my pending test-driver PR and write an assertion as we all know it from NixOS configuration?
