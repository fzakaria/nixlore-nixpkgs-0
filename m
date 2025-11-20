From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: wait for all device nodes to be present
Date: Thu, 20 Nov 2025 08:17:01 +0000
Message-ID: <452645.c3556498239@nixpkgs.nixlore.dev>
In-Reply-To: <452645@nixpkgs.nixlore.dev>
References: <452645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452645#issuecomment-3556498239
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, it seems like this PR broke login via greetd/tuigreet/tty.

It appears that `/dev/nvidiaN` only get created once the compositor starts, so if I wait longer than 1 minute (timeout of the service startup) in the tty before logging in, the CDI service fails.

If I use uwsm to manage my session the problem gets worse in that uwsm waits until all system services are started before even attempting to start the session. => forced 1 min wait, only for the CDI service to fail anyway.
