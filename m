From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-edge,google-chrome,chromium: specify meta.cpeParts
Date: Fri, 23 Oct 2026 19:59:19 +0000
Message-ID: <568040.c6373583243@nixpkgs.nixlore.dev>
In-Reply-To: <568040@nixpkgs.nixlore.dev>
References: <568040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040#issuecomment-6373583243
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not really sure how to review this, or what to look out for. Can you explain why this makes sense to do and what the benefits are (or point me to some documentation where I can read up on this). Then I will gladly approve this

I didn't open this PR, but since I'd love to see this implemented and have done some research on the topic, I'd like to share my thoughts. Please correct me if I'm mistaken on any of this:

Setting `meta.identifiers.cpeParts` gives a package a CPE which identifies it in the NVD (NIST National Vulnerability Database), so its CVEs can be matched to it directly.
Docs: [Software identifiers - CPE](https://nixos.org/manual/nixpkgs/unstable/#sec-meta-identifiers-cpe) in the Nixpkgs manual.

Without it, it is much harder to determine whether a CVE applies to a given package and version (for example, telling apart completely different projects that happen to share a name). That's what the CPE 2.3 fields are for:
`cpe:2.3:a:<vendor>:<product>:<version>:<update>:<edition>:<language>:<sw_edition>:<target_sw>:<target_hw>:<other>`

Without the vendor and version, `meta.identifiers.cpe` is null. Tools that build SBOMs have to fall back to guessing: sbomnix, for example, prefers the exact CPE from nixpkgs metadata and only uses heuristic matching when there isn't one. Because browsers receive a frequent stream of security fixes, they're among the packages where this metadata pays off the most (Firefox already has cpeParts in nixpkgs).

The mapping in this PR matches what I've seen: Chromium's CVEs are filed under `google:chrome` (7,320 of them; `chromium:chromium` has only a handful of stray entries), and today's Edge under `microsoft:edge_chromium` (309), while `microsoft:edge` is mostly the legacy EdgeHTML browser.

Repology is a good example: it fetches CVE information from the NVD and maps CPEs to projects in its database, since naming conventions are rarely consistent across different package repositories.

Right now, only about 358 of the top-level packages in nixos-unstable have a complete `meta.identifiers.cpe`. As a practical example: I am working on a tool that displays vulnerabilities affecting a maintainer's packages. If more packages had complete CPE metadata, I could fetch precise CVE information for each one and its dependencies. Right now, I have to guess from incomplete information and cross-reference other sources.

TL;DR: It's a small change that allows a package to be linked to CVEs without guesswork.
