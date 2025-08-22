From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Fri, 22 Aug 2025 21:15:01 +0000
Message-ID: <432251.c3215679058@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3215679058
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, I see `nsncd` failing way before NetworkManager or gdm even starts. Also, before `nsncd` I see ["System is tainted: var-run-bad"](https://github.com/systemd/systemd/blob/88fb7776198eeacacb699a301155d3f557aba443/src/core/taint.c#L53).

Here are the logs from the last reboot without any `/var/run` set up, I have cut down the kernel init part, as it was half of the logs: [nsncd_issue2.txt](https://github.com/user-attachments/files/21945148/nsncd_issue2.txt) (collected with `journalctl --boot=0`)
