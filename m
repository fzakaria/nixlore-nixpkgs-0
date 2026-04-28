From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: fix changelog URL
Date: Tue, 28 Apr 2026 16:47:37 +0000
Message-ID: <514427.rc3155809159@nixpkgs.nixlore.dev>
In-Reply-To: <514427.rc3155075993@nixpkgs.nixlore.dev>
References: <514427@nixpkgs.nixlore.dev> <514427.rc3155075993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514427#discussion_r3155809159
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -182,7 +182,7 @@ buildDotnetModule rec {
>    passthru.updateScript = ./update.sh;
>  
>    meta = {
> -    changelog = "https://github.com/renode/renode/blob/${version}/CHANGELOG.rst";
> +    changelog = "https://github.com/renode/renode/blob/v${version}/CHANGELOG.rst";

We can't use `tag` here because `src.rev` (the commit hash) is used in `prePatch` to populate the assembly metadata. Switching to `tag` would make `src.rev` resolve to `"refs/tags/v1.16.1"` instead of the actual commit hash, which breaks the assembly info. Upstream's
  `generateAssemblyInfo.sh` doesn't run under Nix's dotnet build, so we handle that step manually via `sed`. See #470522 for the full context.

  The `v${version}` in the changelog URL just matches the tag format on GitHub's web UI, it's not tied to how we fetch the source.
