From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 15:50:05 +0000
Message-ID: <428972.c3127873110@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3127873110
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Waiting for `multi-user.target` probably works because it's very unlikely for a DM to take longer than that to appear, but I don't think there's any causal link there; DMs can be considered started (and therefore unblock the activation of `multi-user.target`) before they're visible.

We could consider this a bug of the services though, right? Ideally they’d use `Type=notify` or something for this. (But I guess it’d be hard.)

Another option would be to use OCR, like the existing tests for LightDM and SDDM (and probably others?). You could just add the string to look for to each display manager.

However I also don’t know if this is really worth upstreaming/building on Hydra; it’s good for verification but seems unlikely to regress in future.
