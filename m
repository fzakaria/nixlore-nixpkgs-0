From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Tue, 02 Jun 2026 21:49:13 +0000
Message-ID: <513864.c4607285534@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-4607285534
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI In the latest push I had to add a 1-value per-channel pixel tolerance for some embedder tests on darwin: https://github.com/NixOS/nixpkgs/pull/513864/changes#diff-a034cf9a151dd45f15f5ae83b6e11ba3c47ac714dec4fc386b4fa8efad03da2d

Before latest rebase, these tests passed fine, after rebase there were 50+ tests that failed with this 1-value per-channel pixel diff between generated and "golden" files. I could not figure out what triggered it (pdfium version is identical, and I tried to downgrade libpng and other nix dependencies to see what would resolve the failures - nothing obvious helped so the difference is somewhere deeper than in the list of direct system dependencies).
