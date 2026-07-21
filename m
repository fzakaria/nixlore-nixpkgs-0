From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: add manual purl matches
Date: Tue, 21 Jul 2026 21:13:54 +0000
Message-ID: <530795.rc3625750366@nixpkgs.nixlore.dev>
In-Reply-To: <530795.rc3398069450@nixpkgs.nixlore.dev>
References: <530795@nixpkgs.nixlore.dev> <530795.rc3398069450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530795#discussion_r3625750366
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchurl {
>      url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
>      hash = "sha256-nzMc1Iq9YxaKh4oYTCox5vVqV2yUn0o7XqMTLmTWkXs=";
> +    meta.identifiers.purlParts = {
> +      type = "github";
> +      spec = "vrana/adminer@${finalAttrs.version}";
> +    };

  For fetchFromGitHub cases, yes - and that is exactly why #454333 already handles those automatically. This PR covers exclusively the cases where automatic inference cannot work. That is the entire point.

  fetchurl URLs don't carry a machine-readable schema

  fetchurl is a raw HTTP fetch. The URL https://github.com/vrana/adminer/releases/download/v4.8.1/adminer-4.8.1.zip looks like a GitHub release, but the same domain also serves:

  - CI-generated tarballs (e.g. jq, where the tarball content differs from the git tree)
  - Legacy github.com/downloads/owner/repo/file paths (see asciidoc in this very PR — https://github.com/downloads/houqp/asciidoc-deckjs/deckjs-1.6.2.zip)
  - Raw commit content (bliss fetches a patch at /raw/${commit}/...)
  - .asc signature files, icon assets, .vsix extension packages, shell completion scripts, .war files...

  Any regex-based inference must handle all these URL shapes correctly without producing false PURLs. That is exactly the brittle if-then-else logic we explicitly set out to avoid with #454333. From the
  discussion there: "How do you determine that the following is pip-tools? It is guessing and trying to reverse engineer the URL." The situation with fetchurl is identical, just applied to a different package.

  The PURL is not always derivable from the URL

  Several cases in this PR make this concrete:

  - arma3-unix-launcher downloads SteamworksSDK-v1.53.0_x64.zip from julianxhokaxhiu/SteamworksSDKCI. No regex over the parent package's URL can produce the correct PURL namespace — only the maintainer knows
  this is the right upstream identity for that build dependency.
  - arrow-cpp embeds a pinned jemalloc-5.3.0.tar.bz2 at its own independent version, separate from Arrow's version.
  - bloodhound-ce has separate embedded downloads for SharpHound and AzureHound at their own version pins.

  These require human knowledge. A URL scanner cannot know that julianxhokaxhiu/SteamworksSDKCI is the authoritative PURL namespace for that SDK.

  The eval cost concern from #454333 does not apply here. This PR is different: it adds meta.identifiers.purlParts only at fetchurl call sites where the
  data cannot be derived automatically. It is inert data - zero additional eval cost - exactly like meta.license or meta.homepage. Nobody pays for it unless they access meta.identifiers.

  If this doesn't live in nixpkgs, it lives nowhere reliable

  If I put this information in an external tool instead, then every SBOM tool must independently maintain the same URL-to-PURL mapping, they diverge, and I as a package maintainer have no place to record the
  correct PURL authoritatively. The design of #454333 created meta.identifiers.purlParts exactly for this purpose. This PR is the follow-through.
