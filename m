From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea service module proposal: Add "openFirewall" support
Date: Thu, 15 Oct 2026 07:26:37 +0000
Message-ID: <574024.c6186849198@nixpkgs.nixlore.dev>
In-Reply-To: <574024@nixpkgs.nixlore.dev>
References: <574024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574024#issuecomment-6186849198
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that already take care of forwardimg the git user to gitea itself?

Gitea distinguishes users based on their SSH keys. The file `~gitea/.ssh/authorized_keys`is populated with users' 1..n respective public keys (entered via the Gitea web UI) as needed, which takes care of the OpenSSH server side of things. When accessing `ssh://gitea@host.example.com/foo`, the SSH key used allows Gitea to map the operation to an individual Gitea user. No further configuration or tooling is necessary. I only run vanilla OpenSSH with Gitea on my machines.

Which brings me to HTTPS access: Gitea _can_ run behind a proxy like NGINX, and admins may have different reasons to choose this setup. I have opted for this myself on occasion. However, Gitea can just as well manage TLS certificates and HTTPS connections all on its own. It only takes a couple of entries in `app.ini` to specify the desired protocol and certificate/key files. That's of course a simpler approach to setup a Gitea instance, and it's the one I typically choose.
