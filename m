From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure environment from display-manager.service is propagated
Date: Sat, 30 May 2026 16:29:30 +0000
Message-ID: <523948.r4395639549@nixpkgs.nixlore.dev>
In-Reply-To: <523948@nixpkgs.nixlore.dev>
References: <523948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523948#pullrequestreview-4395639549
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works for me with GDM launching Hyprland via UWSM and sway (through whichever method our sway module uses by default).

These env vars appear to be propagated into the session on 25.11 too, so we're not changing anything in that regard.

Given that this is a major regression (I couldn't even switch to TTY..), this needs to be backported to 26.05 ASAP. cc @yayayayaka @jopejoe1

(I'd also very much like to know why tf. GDM needs to leak its shit into my session at all? All of this feels immensely stupid. Why can't it just take the env vars given to it and execv like a normal program? I need to look into getting rid of GDM..)

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
