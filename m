From: "Boelensman1" <Boelensman1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] various: manual CPE assignments
Date: Thu, 29 Oct 2026 21:23:56 +0000
Message-ID: <568700.c6508666168@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700#issuecomment-6508666168
X-GitHub-Login: Boelensman1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nodejs CPE here would fix a real gap for us: without meta.identifiers, vulnix looks Node up as nodejs and sbomnix guesses cpe:2.3:a:nodejs:nodejs, while the NVD uses nodejs:node.js, so neither (nor Grype through sbomnix) matches any Node CVE. We checked vulnix's NVD data: 0 CVEs for Node 24.0.0 as nodejs, 19 as node.js. 

With the recent brotli2shell rce in nodejs, this seems like a worthwile endeavor.

Since you mentioned splitting this PR up, would a separate PR for nodejs help? I'm happy to open it, crediting your change.

LLM disclaimer: Investigated with help from Claude Code
