From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Tue, 23 Dec 2025 13:37:31 +0000
Message-ID: <432529.c3686663833@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3686663833
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for expanded context over the present PR, here's my sense of what stuff in [selfhostblocks' `/contracts`](https://github.com/ibizaman/selfhostblocks/tree/main/modules/contracts), as well as outstanding [suggested contracts](https://github.com/ibizaman/selfhostblocks/issues?q=is%3Aissue%20state%3Aopen%20label%3A%22new%20contract%22) (would) actively use:

| v area / > component | request | result |
|-|-|-|
| `ssl` | | Y |
| `mount` | | Y |
| `backup` (PR: `fileBackup`) | Y | [^1] |
| `databasebackup` (PR: `streamingBackup`) | Y | [^1] |
| `secret` | Y | Y |
| s3 | Y | Y |
| smtp | Y | Y |
| ldap | Y | Y |
| vars | Y | Y |
| sso | ? | ? |

[^1]: while a result structure is implemented here, consumers generally seem not to use this themselves yet so far, instead leaving such decisions to the user and provider, which i agree seems sensible here

my take-away from this is that from what we have so far, `secret` is the most canonical in the sense of utilizing the round-trip mechanism.

i think areas not requiring the round-trip perhaps could already get their own PRs to e.g. add in `lib.types`, without necessarily depending on this round-trip PR - allowing us to already get the 20-80 while simplifying this PR.

while that would render what's left here both more homogeneous while also maybe leaving less sample implementations here so far, for reviewing purposes such scoping could be a step forward: this could perhaps prevent trip-ups such as my (if not also @fricklerhandwerk's) alternative implementation attempts that turned out not to generalize to the canonical use-case here. (documentation/testing might get a bit easier too for types, given their `check`s could settle for unit over vm tests.)
