From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Wed, 01 Oct 2025 10:43:29 +0000
Message-ID: <442340.c3355747097@nixpkgs.nixlore.dev>
In-Reply-To: <442340@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#issuecomment-3355747097
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm so we just reinvent systemd credentials... you can't just give the needed ownership to the secrets instead? this is misleading on a couple levels

let's think about this... why are we still running the master process as root? do we still have a concrete reason to do so? nixos already cheats here by running each pool as it's own process - maybe the socket path is the problem? change that and likely we can stop running as root which sounds better, at least to me...

thoughts, anyone?
