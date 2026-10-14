From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Wed, 14 Oct 2026 17:39:05 +0000
Message-ID: <569006.c6174493816@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-6174493816
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up now that ESR 140 is officially EOL. We're up to 83 👍 on #568692 and counting. This is clearly an important package to a lot of people.

@Mynacol, I still think this PR is a better solution than #572466. Can you add `meta.knownVulnerabilities` to Firefox 140 and include it in `permittedInsecurePackages`?

@mweinelt @LeSuisse @jopejoe1, is [this comment](https://github.com/NixOS/nixpkgs/pull/572466#issuecomment-6098848632) the team's stance, and is it an objection to any committer merging or only to merging it yourself? Is there an issue with the Hydra exception that I'm not seeing, and, if so, is #572466 acceptable?

If neither is acceptable, what is the specific blocker to the plan I laid out in the previous comment, and what can we concretely do to get this package fixed in an acceptable way? This has the exact same shape as many packages in nixpkgs with `knownVulnerabilities` bundling an EOL browser engine:
- `pencil`
- `hakuneko`
- `sidequest`
- `pulsar`
- `beekeeper-studio`

as well as many EOL versions kept in tree such as:
- `electron_39`/`40`/`41`
- `dotnet-sdk_6`/`7`
- `elasticsearch7`
- `kanidm_1_10`, which is also included in `permittedInsecurePackages` to build on Hydra
