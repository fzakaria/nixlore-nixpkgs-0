From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sabnzbd: add secretValues option
Date: Sun, 05 Jul 2026 18:28:55 +0000
Message-ID: <538189.c4887141345@nixpkgs.nixlore.dev>
In-Reply-To: <538189@nixpkgs.nixlore.dev>
References: <538189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538189#issuecomment-4887141345
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the move in that case would be to first render the secrets into an ini file and then merge it with the same merge semantics as secretFiles, without relying on replace-secrets. The same key in different sections wouldn't be a problem, since the option tree below `secrets` can mirror the one below `settings`. Lists would be tricky, but the sabnzbd config doesn't contain any (structured) lists at the moment in any case
