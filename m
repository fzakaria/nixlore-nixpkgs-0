From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: provision writable state and add NixOS service
Date: Fri, 25 Sep 2026 00:07:00 +0000
Message-ID: <566538.rc4099729930@nixpkgs.nixlore.dev>
In-Reply-To: <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
References: <566538@nixpkgs.nixlore.dev> <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566538#discussion_r4099729930
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix

issue (blocking): this is a big breaking change

wrapping the binary has actually been discussed before (see https://github.com/NixOS/nixpkgs/pull/511744#issuecomment-4649893833), but, while i'm not the most well-versed in wrapping packages (and i'm not even sure what the best approach would be), i don't think this is the way to do it.

more specifically, i'm of the opinion that wrapping the binary in _this_ way might do more harm than good when it comes to downstream modules (such as [this one](https://github.com/nix-community/home-manager/blob/master/modules/services/openlinkhub.nix) in home-manager).

critically, as it stands right now, OpenLinkHub is meant to be used as a long-running systemd service and _not_ as a general CLI tool (the lack of a simple help command can attest to this).

i think a better approach at the moment would be to **leave the package as-is** and **only apply the provisions in the NixOS module**. i recommend looking at the above home-manager module for guidance on how to approach this.
