From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {vscode-extensions.Google.gemini-cli-vscode-ide-companion,gemini-cli,gemini-cli-bin}: add warning
Date: Tue, 23 Jun 2026 21:05:06 +0000
Message-ID: <522364.rc3462927065@nixpkgs.nixlore.dev>
In-Reply-To: <522364.rc3293401242@nixpkgs.nixlore.dev>
References: <522364@nixpkgs.nixlore.dev> <522364.rc3293401242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522364#discussion_r3462927065
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -112,6 +112,7 @@ buildNpmPackage (finalAttrs: {
>      homepage = "https://github.com/google-gemini/gemini-cli";
>      license = lib.licenses.asl20;
>      sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    knownVulnerabilities = [ "gemini-cli will be deprecated and removed in a future release." ];

In hindsight, I think it would've been fine to land the `knownVulnerabilities` warning, with a FIXME comment about switching to `meta.problems`. I don't think using `meta.problems` needed to delay this PR by a month 😁 

Hopefully the [solution](https://github.com/NixOS/nixpkgs/pull/533376) is close enough that there's no reason to do that now, though.
