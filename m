From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librelane: 3.0.4 -> 3.0.8
Date: Wed, 12 Aug 2026 16:23:50 +0000
Message-ID: <551846.c5269496594@nixpkgs.nixlore.dev>
In-Reply-To: <551846@nixpkgs.nixlore.dev>
References: <551846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551846#issuecomment-5269496594
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage re: \`pythonRelaxDeps = [ "click" ]\` — yes, still needed: librelane 3.0.8's own \`pyproject.toml\` pins \`click>=8,<8.3\`, but nixpkgs currently pins \`click\` at 8.3.3, which is outside that range. Without the relax it'd fail dependency resolution.

Also pushed \`__structuredAttrs = true\` per your other suggestion.
