From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm 8 EOL
Date: Sat, 27 Jun 2026 09:56:24 +0000
Message-ID: <529286.c4816537188@nixpkgs.nixlore.dev>
In-Reply-To: <529286@nixpkgs.nixlore.dev>
References: <529286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529286#issuecomment-4816537188
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit referenced above (opentofu-mcp-server: migrate from pnpm_8 to pnpm_9) has been abandoned - pnpm_9 is itself EOL (#529285), so it doesn't help. The real blocker is that v1.0.0 uses lockfileVersion: '6.0' (pnpm 8 format), which pnpm 9+ rejects. Upstream main already has a pnpm 10-compatible lockfile but hasn't tagged a release yet. Waiting one week for a v1.0.1 tag, then will bump to an unstable snapshot with pnpm_10 + fetcherVersion = 4 if needed.
