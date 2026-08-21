From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 21 Aug 2026 07:25:44 +0000
Message-ID: <524420.r4988935632@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#pullrequestreview-4988935632
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and added all the module (and test/package) changes I wanted to make here, just for easier review and discussion. The main thing I realized was that the APP_URL was forced to be https, and that you were forced to set the domain option in the first place.

You don't technically need a domain for a minimal installation, and setting one just causes the panel to try to redirect you to said domain, regardless if it's reachable or not. Having APP_URL be empty seems to disable this behavior, so you can access the panel via the server's local IP. This allows it to be used easier with like, tailscale, on a local network, or for testing.

Maybe this option should also be renamed to `url` with this change, I'm not sure.

I also have documentation changes I'd like to make, but those are linked in my last comment already.
