From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: nondeterminstic 2/5 of the time
Date: Fri, 03 Jul 2026 19:44:05 +0000
Message-ID: <537940.c4878985776@nixpkgs.nixlore.dev>
In-Reply-To: <537940@nixpkgs.nixlore.dev>
References: <537940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537940#issuecomment-4878985776
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UUID difference only appears in the logs: `Minimize = "guess";` creates a temporary filesystem first (with a randomized UUID), uses it to determine the minimal size, and then writes the final filesystem with a stable UUID.

The random UUID is created here, I think: https://github.com/systemd/systemd/blob/19ddfe27b4a2f039866d365cffbc377f5c242b31/src/repart/repart.c#L9752
