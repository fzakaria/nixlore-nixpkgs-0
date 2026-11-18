From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: default withLdns to false
Date: Wed, 18 Nov 2026 09:19:00 +0000
Message-ID: <571725.c6974268861@nixpkgs.nixlore.dev>
In-Reply-To: <571725@nixpkgs.nixlore.dev>
References: <571725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571725#issuecomment-6974268861
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, I don't think this should have been backported. It broke my backups this morning due to `VerifyHostKeyDNS=yes` not trusting the fingerprints anymore, and took me a while to figure out this was the reason. As far as I can tell, this was not really a security issue?
A changelog entry would have been good too, but now that it has been backported I feel like it doesn't matter anymore.

I overall agree with the change, the setup I had was probably incorrect, but I'd have preferred if it had been a change when upgrading to 26.11 and not overnight.
I added `trust-ad` to resolvconf's options and everything works now.
