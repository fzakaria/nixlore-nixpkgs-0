From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Fri, 30 Jan 2026 13:42:06 +0000
Message-ID: <427528.c3823825928@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3823825928
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what google shows me, that could be a red herring and was already an issue before.

Sorry, you're way behind on the discussion of that particular error. Read the related threads.

> What you are asking for, is running a service that talks to potentially untrusted input with complete root permissions, so every exploit would be fatal

What I am asking for is the status quo. As has been said before, it's great that you want to move in a more secure direction (although of course I am wary of all the bugs in systemd in this regard), but you can't do this by breaking workflows completely and without providing a way to fix it. Right now, this requires `strace`'ing wpa_supplicant and carefully debugging what exactly it's running into to try and work around all the problems, which is absolutely non-trivial and which the vast majority of users probably won't be able to do.
