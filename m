From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Wed, 19 Nov 2025 16:11:44 +0000
Message-ID: <463029.c3553545108@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-3553545108
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would you deal with network disconnections during remote activations in that case?

Sorry, I didn't mean to remove the `systemd-run` if it is working as expected. Only if it isn't working as expected, in this case having the additional complexity of running things inside `systemd-run` is not really worth it.

BTW, if there is a better solution that we could use for remote activations maybe we can replace `systemd-run`. There is one issue that we need to keep in mind though that remote activations doesn't only mean using `--target-host`, but also you SSH'ing to a remote machine and running `sudo nixos-rebuild switch`. It was for this use case that `systemd-run` was introduced initially (I wrote the PR, here it is: https://github.com/NixOS/nixpkgs/pull/258571).
