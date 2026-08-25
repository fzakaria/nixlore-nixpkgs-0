From: "lPhiNix" <lPhiNix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLauncher: networking is completely broken
Date: Tue, 25 Aug 2026 17:08:13 +0000
Message-ID: <536972.c5413958665@nixpkgs.nixlore.dev>
In-Reply-To: <536972@nixpkgs.nixlore.dev>
References: <536972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536972#issuecomment-5413958665
X-GitHub-Login: lPhiNix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ATLauncher sends the SHA-1 hash of its own .jar file in the User-Agent to its own API (api.atlauncher.com).

The API returns a 403 error unless that SHA-1 hash matches a JAR file from an official version. The nixpkgs package is compiled from source code (Gradle shadowJar), ​​so its hash is never included in the allowlist. All calls to /v2/graphql fail, for all versions. This is deterministic and does not throttle request speed.

Controlled tests against https://api.atlauncher.com/v2/graphql (identical request, only the UA hash varies):
| SHA-1 in UA | Version | Result |
|---|---|---|
| source-built 3.4.40.4 jar (84f6433e…) | 3.4.40.4 | 403 |
| same source-built hash | 3.4.41.2 | 403 |
| official 3.4.40.4 jar (88d1621d…) | 3.4.40.4 | 200 |
| official 3.4.41.2 jar (5cbace63…) | 3.4.41.2 | 200 |

This contradicts the suggestion to "simply update the version" (a JAR compiled from the current version's source code still returns a 403 error) and clarifies that this is not a temporary speed limitation. It agrees with the analysis in #396123.

The solution would be to distribute the official pre-compiled .jar within the package.

Please investigate this case, as this package is currently unusable.
