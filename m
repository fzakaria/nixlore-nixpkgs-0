From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 02 May 2026 21:09:43 +0000
Message-ID: <482821.rc3177225587@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3177225587
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix b/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix
> @@ -1,16 +1,24 @@
> [...]
>  {
>    publisher,
>    name,
>    version,
>    arch ? "",
>    sha256 ? "",
>    hash ? "",
> +  signatureHash ? "",

Honestly this entire file's abstraction feels a little clunky. I think it'd make more sense to have a file defining `fetchVsixFromVscodeMarketplace` rather than `mktplcExtRefToFetchArgs`. Maybe then it'd make more sense why certain inputs get ignored.

Alternatively, maybe it'd make sense to use a lenient `...` set-pattern instead of a strict set-pattern that must list irrelevant arguments that this part of the implementation shouldn't need to know about.

Both of these are pre-existing structural issues _highlighted by_ this PR, so it's not necessarily this PR's job to address them.
