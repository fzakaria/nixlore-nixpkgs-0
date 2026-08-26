From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Wed, 26 Aug 2026 13:32:23 +0000
Message-ID: <556710.rc3863229979@nixpkgs.nixlore.dev>
In-Reply-To: <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3863229979
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -413,10 +414,23 @@ in
> [...]
> +      ];
> +      listenStreams = [
> +        ""
> +        cfg.daemonSettings.Definition.socket
> +      ];
> +      socketConfig = {
> +        SocketGroup = "fail2ban";
> +        SocketMode = "0660";

Access to the fail2ban socket can probably be used to make the fail2ban service execute arbitrary code, by installing an action with `fail2ban-client set <JAIL> addaction <ACT> <Python script of your choice>` and triggering it.

While I think allowing access by selected users is preferable to requiring every one to be root in the first place it should be documented somewhere to prevent users from granting permissions without understanding the consequences.
