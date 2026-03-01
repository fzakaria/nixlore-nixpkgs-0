From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Sun, 01 Mar 2026 23:12:30 +0000
Message-ID: <493446.c3981259712@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3981259712
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention in the comment above: that`nmcli -m any --set-power-state-low` is what `nmcli radio wwan off` internally calls, but does not wait for its completion.

The reason why I am calling it in the script is that I want to be 100% sure that the power state of the modem is actually set to low before suspening. This should be really effective at preventing these wake ups.

Notice that the power state of the modem can even be set to off instead of low. I did not explore this, but it might give us even a stronger guarantee.
