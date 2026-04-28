From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Tue, 28 Apr 2026 18:34:38 +0000
Message-ID: <513348.c4338083547@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4338083547
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I've created #514498 as a path forward to address the situation.

To summarise in brief options mentioned in this issue:

| Option | Pro | Con
| --- | --- | ---
| Patch groff with upstream changes | uses existing upstream changes addressing the issue | performance regression still measurable compared to groff 1.23.0
| Revert to groff 1.23.0 | Restoring to previous performance | outdated version (released June 2023) groff in nixpkgs with bugs and lacking changes and improvements
| Split configuration.nix.5 into sections | follows practices from other "large" manpages, e.g. zshall (~30k lines) | search use-case for options still slow
| Pre-rendering configuration.nix.5 | One time rendering cost, fast display afterwards | Lacking text-reflow according to terminal width (`$COLUMNS)`
| Compile recent groff with old behaviour | Possibility to tailor groff to user needs | Uncertain if possible and supported by upstream
| Introduce groff_1_24_1 package | ? | old and outdated groff in base/stdenv

Anything I missed?
