From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nscd: DNS leaks through namespaces
Date: Thu, 31 Jul 2025 11:21:38 +0000
Message-ID: <428554.c3139536398@nixpkgs.nixlore.dev>
In-Reply-To: <428554@nixpkgs.nixlore.dev>
References: <428554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428554#issuecomment-3139536398
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered the same issue. As a workaround, I create a dedicated mount namespace for the target network namespace, and mount the following:
- A custom `/etc/nsswitch.conf` (e.g. removing `resolve [!UNAVAIL=return]` to avoid DNS leaks via D-Bus into the `systemd-resolved` instance running in the init network namespace)
- A dedicated `/etc/resolv.conf` 
- An isolated `/var/run/nscd` directory

Then I run a separate nsncd instance for that netns—probably using a different set of NSS modules, depending on the setup.

With this setup, programs—glibc-based or otherwise—running inside that network and mount namespace will not leak DNS queries, while NSS continues to function correctly for glibc applications.

---

As for making nsncd netns-aware—I think that's going to be pretty complicated. DNS resolution isn’t just about the network namespace; it can also depend on the mount namespace, like when you have per-netns `/etc/resolv.conf` or `/etc/nsswitch.conf`.
