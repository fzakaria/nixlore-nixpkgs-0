From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] davmail: Revert "fix: temp zulu davmail"
Date: Wed, 01 Apr 2026 11:11:18 +0000
Message-ID: <501349.rc3021398273@nixpkgs.nixlore.dev>
In-Reply-To: <501349.rc2962920954@nixpkgs.nixlore.dev>
References: <501349@nixpkgs.nixlore.dev> <501349.rc2962920954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501349#discussion_r3021398273
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
> @@ -80,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Java application which presents a Microsoft Exchange server as local CALDAV, IMAP and SMTP servers";
>      homepage = "https://davmail.sourceforge.net/";
>      license = lib.licenses.gpl2Plus;
> -    maintainers = with lib.maintainers; [ peterhoeg ];
> +    maintainers = with lib.maintainers; [
> +      peterhoeg
> +      doronbehar
> +    ];

> Sure, maybe we should move the maintainer changes to a new PR?
> 
> I think I'd prefer to make my own PR adding myself as maintainer, and that way this MR is 1:1 to reverting the erroneous `temp zulu` commit.

The fact this is separated to commits is good enough in my opinion - `git blame` and all of this kind of tooling should filter out these kind of changes.
