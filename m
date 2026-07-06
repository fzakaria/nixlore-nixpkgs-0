From: "heytcass" <heytcass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd-refresh.service fails with `Failed to obtain auth`
Date: Mon, 06 Jul 2026 01:03:09 +0000
Message-ID: <530906.c4888282292@nixpkgs.nixlore.dev>
In-Reply-To: <530906@nixpkgs.nixlore.dev>
References: <530906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530906#issuecomment-4888282292
X-GitHub-Login: heytcass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be fixed on master by d9bf382cad (`nixos/fwupd: allow fwupd-refresh user to refresh metadata via polkit`, 2026-06-04): the module now ships a polkit rule allowing `org.freedesktop.fwupd.get-remotes` / `org.freedesktop.fwupd.refresh-remote` for the `fwupd-refresh` service user.

Data point confirming the approach: hit this exact failure on a 26.11pre (nixos-unstable 2026-06-06, which predates the fix); adding the equivalent rule via `security.polkit.extraConfig` immediately resolved `fwupd-refresh.service`. This issue can likely be closed once the fix reaches the channel.
