From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Tue, 21 Jul 2026 18:29:08 +0000
Message-ID: <539810.c5037625127@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#issuecomment-5037625127
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ninelore, upon first login after switching to oo7, the daemon attempts to migrate v0 keyrings (gnome-keyring) to v1. And starting on oo7 0.7.0, after a successful migration, the previous keyring no longer will be deleted and instead will be renamed.

> Various fixes and improvements following oo7-daemon's inclusion in GNOME OS. Most notably, successfully migrated keyrings are no longer deleted. Instead, a <keyring-name>.stamp file is created to prevent re-migration, leaving the cleanup of old data to the user rather than risking loss of sensitive data.
> - _From oo7 0.7.0.alpha changelog_

Are there any considerations we should take into account to decide if this migration mechanism is enough to make the change directly or put it behind a `stateVersion` check?
