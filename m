From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazarr: harden systemd service
Date: Sun, 23 Aug 2026 15:08:36 +0000
Message-ID: <547944.r5002686760@nixpkgs.nixlore.dev>
In-Reply-To: <547944@nixpkgs.nixlore.dev>
References: <547944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547944#pullrequestreview-5002686760
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Sorry I took a long time, but I have been away/busy :sweat_smile: 

I decided to avoid `MemoryDenyWriteExecute = true` because it would break JIT (not sure if Python currently has it, but it seems like it might soon)

I also didn't add `PrivatePIDs = true` because no other service in nixpkgs uses it and I don't think it makes that much of a difference anyway.

And I had to leave out `SocketBindDeny` and `SocketBindAllow` because it breaks outgoing connections (including to sonarr/radarr), possibly because it needs to bind to ports `10000-65535`. We could add those ports instead, but I'm worried it might break something else too.

We still get an exposure score of 1.1.
