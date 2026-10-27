From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: CLAUDE_CODE_CERT_STORE=system breaks TLS on darwin (UNABLE_TO_GET_ISSUER_CERT_LOCALLY)
Date: Tue, 27 Oct 2026 21:36:57 +0000
Message-ID: <579204.c6454203850@nixpkgs.nixlore.dev>
In-Reply-To: <579204@nixpkgs.nixlore.dev>
References: <579204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579204#issuecomment-6454203850
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use the _claude agents_ subcommand, be sure to find its daemon process and kill that one, then set the "CLAUDE_CODE_CERT_STORE" environment variable (such as to "bundled,system"), then invoke _claude agents_ again, which will create a replacement daemon using the proper set of certificates.
