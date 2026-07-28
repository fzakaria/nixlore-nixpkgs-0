From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix spike of packet loss during wireguard refresh
Date: Tue, 28 Jul 2026 20:32:12 +0000
Message-ID: <546195.c5109363005@nixpkgs.nixlore.dev>
In-Reply-To: <546195@nixpkgs.nixlore.dev>
References: <546195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546195#issuecomment-5109363005
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I was using the networkd backend. It certainly didn't produce 40ms blips, it was more like 4s (I didn't measure very precisely, but on the order of some seconds).

Thank you for the suggestion - with the scripted backend, I have no packet loss at all (tested by running `ping -i0.1` while executing the copy-pasted `wg set wg0 peer` command from the refresh systemd unit).

Perhaps we should document somewhere that the scripted backend is the working one, in case your or peer IP may change...
