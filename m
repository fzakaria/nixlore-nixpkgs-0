From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy/Procedure for additions to knownVulnerabilities with dependents
Date: Sat, 30 Aug 2025 12:42:54 +0000
Message-ID: <438361.c3239240671@nixpkgs.nixlore.dev>
In-Reply-To: <438361@nixpkgs.nixlore.dev>
References: <438361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438361#issuecomment-3239240671
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also agree that a notification of some sort, notably for downstream consumers, would be nice but I see this is discussed in the sub-issue.

I see the `knownVulnerabilities` tag as a way to tell nixpkgs consumers that we (nixpkgs maintainers) are aware of an issue, have triaged it, but cannot address it in the short or medium term. As a consumer, you now have to evaluate whether the issue is relevant to your use cases/threat model, but ultimately you are on your own.

In my opinion the `knownVulnerabilities` tag is not intended to/cannot be exhaustive. There are vulnerable packages that lack this tag for two main reasons:
* **No triage or awareness**: No one has triaged or is aware of the issue yet. Detecting such packages should fall under the responsibility of the security tracker (see [nix-local-security-scanner](https://github.com/Nix-Security-WG/nix-local-security-scanner)).
* **Ecosystem-wide impact**: The issue affects the entire ecosystem. While this is not ideal, we are not in a worse position than other distributions or package sets, and resolving it require work beyond the Nix ecosystem. These days we have the situation for packages like `libxml2` and `libxslt`.

I do not believe in applying some sort of severity threshold to apply the tag. Properly assessing severity requires context and knowledge of specific use cases, which is difficult for us to determine from our position. While an unauthenticated root RCE is clearly more critical than an authenticated client-side ReDoS, such clear-cut cases are rare.  
On the other side, there are also bogus issues that we should not burden users with (and, when they have a CVE ID, we should consider working with the CNA to reject it).


For end-of-life software, the general process should be in my opinion:
* **Drop from unstable**: We cannot maintain software that is no longer supported upstream.
* **Tag with `knownVulnerabilities` on stable branches**: We lack the capacity to maintain it or determine whether issues in supported versions also affect unsupported ones we might still provide (see also [Node.js’ approach to EOL CVEs](https://nodejs.org/en/blog/vulnerability/updates-cve-for-end-of-life)).
* **Proactively drop soon-to-be-EOL versions**: When possible, we should remove versions that will reach EOL before the end of the next stable cycle to minimize the workload for stable users during a cycle.
