From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: prevent VNC workers from restarting containers
Date: Sun, 25 Oct 2026 22:29:05 +0000
Message-ID: <578580.c6404284658@nixpkgs.nixlore.dev>
In-Reply-To: <578580@nixpkgs.nixlore.dev>
References: <578580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578580#issuecomment-6404284658
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to make sure I have the right context: this can only happen if the nspawn instance terminates right after startup, no? Because that's where NspawnVnc is being set up.

What I'm wondering is, can't we check for the nspawn instance being up and otherwise stop the VNC worker / not start them at all?

In any case, this seems like an oddly cut abstraction, execute/success/wait_for_x, but w/o starting the instance and I'd be interested in exploring if we truly need that.
