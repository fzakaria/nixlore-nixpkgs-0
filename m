From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gcr-ssh-agent: fix env SSH_AUTH_SOCK
Date: Tue, 24 Nov 2026 21:20:40 +0000
Message-ID: <531473.c7144804181@nixpkgs.nixlore.dev>
In-Reply-To: <531473@nixpkgs.nixlore.dev>
References: <531473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531473#issuecomment-7144804181
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apparently made a duplicate PR over at https://github.com/NixOS/nixpkgs/pull/592697. I think it's a bit imprecise to say that SSH_AUTH_SOCK isn't set (ever) -- it gets set in the graphical environment, because it inherits the systemd user environment (see `systemctl --user show-environment | grep SSH_AUTH_SOCK`). But when e.g. logging in over ssh, _then_ the variable is not set.
