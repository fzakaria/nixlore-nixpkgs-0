From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: add idMapping option to bindMounts
Date: Tue, 13 Oct 2026 07:16:53 +0000
Message-ID: <570015.r5500039127@nixpkgs.nixlore.dev>
In-Reply-To: <570015@nixpkgs.nixlore.dev>
References: <570015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570015#pullrequestreview-5500039127
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From the [systemd-nspawn docs](https://www.freedesktop.org/software/systemd/man/latest/systemd-nspawn.html#--bind=): "Takes one of: ... or a colon-separated triple of source path, destination path and mount options."

Therefore, although I don't have a machine to test with, I believe this wouldn't work in the case of `d.hostPath` being unset. The fix is probably fairly simple, setting the else case to `"${d.mountPoint}:${d.mountPoint}"` would ensure a triple is always passed with this option while being effectively equivalent for cases without it.

Aside from that I think this is fine; some nicer docs on what exactly the options mean would be useful, but that man page is pretty hard to parse so I understand if you don't want to do that. (Even something small like "this is the recommended option for most purposes" would be appreciated; see for example the privateUser option docs.)
