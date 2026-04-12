From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: autoconnect/reauth seems to fail
Date: Sun, 12 Apr 2026 20:37:46 +0000
Message-ID: <509367.c4232701019@nixpkgs.nixlore.dev>
In-Reply-To: <509367@nixpkgs.nixlore.dev>
References: <509367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509367#issuecomment-4232701019
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yea so sounds like I at some point manually set --operator=jasper, adding that to extraUpFlags fixes it for me.

Yep, `tailscale up` requires you to pass all of the same flags for any future invocations, unless you specify otherwise. So it appears you've fixed for your use-case of the nix service for now?

> However according to this comment https://github.com/tailscale/tailscale/issues/12307#issuecomment-2142876698 it seems like using tailscale up to change settings is no longer recommended?

Nice. I hadn't seen `tailscale set`. That definitely looks like a better UX for this kind of configuration and issues that come up with `tailscale up` if you are running commands manually and trying to configure. Although, the constraints with `tailscale up` seem sort of nice for keeping tailscale configuration up-to-date with nix configuration.
