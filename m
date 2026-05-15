From: "lk251" <lk251@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] litellm: mark CVE-2026-40217 as known vulnerability
Date: Fri, 15 May 2026 23:27:59 +0000
Message-ID: <519432.c4464498814@nixpkgs.nixlore.dev>
In-Reply-To: <519432@nixpkgs.nixlore.dev>
References: <519432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519432#issuecomment-4464498814
X-GitHub-Login: lk251
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this after further checking: I now think this vulnerability marker is not correct for release-25.11.

Why I originally opened it:

* The NixOS security tracker / generated Nixpkgs issue explicitly listed litellm 1.75.5@nixos-25.11 as affected.
* The NVD/MITRE wording for CVE-2026-40217 is broad, saying LiteLLM “through 2026-04-08”, which made it plausible that 1.75.5 was included.

After checking more specific sources and upstream code, I think that initial match was probably too broad:

* GitHub Advisory / GHSA-wxxx-gvqv-xp7p lists affected versions as >= 1.81.8, < 1.83.10.
* OSV and GitLab’s advisory database show the same introduced/fixed range.
* release-25.11 has litellm 1.75.5, which is below the introduced version.
* The described vulnerable surface is POST /guardrails/test_custom_code.
* In upstream v1.75.5-stable, I do not find that endpoint.
* I also do not find the later custom_code guardrail subsystem containing the compile/exec-based custom-code path; that appears in later 1.8x code.

So my current read is that the NixOS tracker likely mapped the broad NVD wording onto 1.75.5, while the more precise ecosystem advisories and upstream code do not support marking 1.75.5 as affected for this CVE.

Sorry for the noise, and thanks for the review/triage.
@isfinne @krrish-berri-2 correct me if I'm wrong here, thanks!
