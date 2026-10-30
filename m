From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: bundle new roslyn-lanugage-server
Date: Fri, 30 Oct 2026 16:01:33 +0000
Message-ID: <580439.c6527255267@nixpkgs.nixlore.dev>
In-Reply-To: <580439@nixpkgs.nixlore.dev>
References: <580439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580439#issuecomment-6527255267
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, what I think may be a good addition is testing `roslyn-language-server --stdio --version`, like I did in my PR

yeah the issue with that was that I don't think it tests anything.
It's because `--version` is a simple pass-through to `Microsoft.CodeAnalysis.LanguageServer` so both will always return the same value. It basically only tests if the new server is able to start the old one, but we cover that already in `thin-client` and ` thin-client-daemon`.
Those two will also be simplified once `roslyn-language-server` becomes the default binary. I don't think it is just yet so we should keep `Microsoft.CodeAnalysis.LanguageServer` here as the default still.
