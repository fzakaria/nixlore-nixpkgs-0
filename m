From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendkim: fix CVEs
Date: Tue, 19 May 2026 11:15:05 +0000
Message-ID: <517633.rc3265821127@nixpkgs.nixlore.dev>
In-Reply-To: <517633.patch.7c3b0c71f635@nixpkgs.nixlore.dev>
References: <517633@nixpkgs.nixlore.dev> <517633.patch.7c3b0c71f635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517633#discussion_r3265821127
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
> @@ -63,11 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.unix;
>      mainProgram = "opendkim";
> -    knownVulnerabilities = [
> -      "CVE-2020-35766: Privilege escalation in test suite"
> -      "CVE-2022-48521: Specially crafted e-mails can bypass DKIM signature validation"
> -      "Upstream OpenDKIM hasn't been updated in years, and is assumed to be unmaintained. Consider using an alternative such as rspamd."

The unmaintained warning should stay even if the CVEs are fixed, IMO.
