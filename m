From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.157.0 -> 1.158.0
Date: Mon, 07 Dec 2026 18:03:16 +0000
Message-ID: <598816.c7491337855@nixpkgs.nixlore.dev>
In-Reply-To: <598816@nixpkgs.nixlore.dev>
References: <598816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598816#issuecomment-7491337855
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `1.severity: security` label because of the following fixes (see changelog):

- [GHSA-xf94-7395-3395](https://github.com/VictoriaMetrics/VictoriaMetrics/security/advisories/GHSA-xf94-7395-3395): reject GET/HEAD and cross-origin requests at state-changing endpoints (CSRF)
- [GHSA-pmpp-45mf-4rc3](https://github.com/VictoriaMetrics/VictoriaMetrics/security/advisories/GHSA-pmpp-45mf-4rc3): vmbackup could write files outside `-dst` during server-side copy
- [GHSA-4rq4-m962-f6vc](https://github.com/VictoriaMetrics/VictoriaMetrics/security/advisories/GHSA-4rq4-m962-f6vc): multiple `extra_filters` merged with OR, allowing reads outside proxy-enforced filters

26.11 is on 1.157.0, so it's affected too. 
Upstream also shipped these fixes in LTS 1.148.11. 
Since 1.158.0 seems to have breaking changes I'll leave the backport decision to the maintainers. Thanks!
