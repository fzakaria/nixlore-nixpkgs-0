From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use Markers systemd unit property
Date: Tue, 16 Sep 2025 07:39:20 +0000
Message-ID: <439222.c3296289116@nixpkgs.nixlore.dev>
In-Reply-To: <439222@nixpkgs.nixlore.dev>
References: <439222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439222#issuecomment-3296289116
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though I think this is a great change; I think we default to `stop-and-start` for basically every unit in NixOS that doesn't explicitly opt out of that behavior by setting `stopIfChanged = false`. So I think for this to be high impact we should really start discussing changing the default of `stopIfChanged` to `false` and only setting it to `true` for units that really need it. 

I think the original rationale of this was is to make sure that the `ExecStop` executes with the old derivation and the `ExecStart` executes with the new one.   Two examples I can think of where this is important are scripted networking and `networking.firewall`.
 But given almost no service has an `ExecStop` I think the default here is kind of bonkers legacy cruft.

Related: https://github.com/NixOS/nixpkgs/issues/49528
