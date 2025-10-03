From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stdenv: pURL perl implementation
Date: Fri, 03 Oct 2025 21:24:07 +0000
Message-ID: <448343.c3367252385@nixpkgs.nixlore.dev>
In-Reply-To: <448343@nixpkgs.nixlore.dev>
References: <448343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448343#issuecomment-3367252385
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp:

> An issue with the CPAN pURLs is the inclusion of the (required) author id. Since authors can vary across versions for authorized distributions, this could cause problems with version ranges and mapping to the single `affected.packageURL` field coming to CVE.
> 
> According to [cpan-definition.md](https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/cpan-definition.md), the implementation in this PR is correct however.
> 
> On CPAN multiple maintainers can have permissions to publish authorized releases for a distribution, for example:
> 
> * TIMB published [DBI 1.643](https://metacpan.org/release/TIMB/DBI-1.643)
> * HMBRAND published [DBI 1.644](https://metacpan.org/release/HMBRAND/DBI-1.644)
> 
> Since the [pURL support](https://github.com/CVEProject/cve-schema/pull/407) in the new CVE format seems to only support a single `packageURL` in the `affected` section, a correct pURL like `pkg:cpan/HMBRAND/DBI` would give a false negative for a hypothetical vulnerability that effects versions 1.643 through 1.644.
> 
> I think we should wait adding pURLs to `perl-packages.nix` until this concern has been addressed or resolved in the pURL specification. @pombredanne @sjn
