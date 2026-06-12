From: "Seudonym" <Seudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Fri, 12 Jun 2026 11:32:44 +0000
Message-ID: <529449.rc3403016307@nixpkgs.nixlore.dev>
In-Reply-To: <529449.rc3402977366@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.rc3402977366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3403016307
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -34,6 +34,8 @@
>  
>  - `services.firezone.server.provision` has been removed due to it being unmaintanable. Remove all uses of provisioning and use the WebUI to configure firezone.
>  
> +- The `services.syncthing` module now updates the Syncthing REST API using partial updates (`PATCH`) instead of full replacements (`PUT`) for general settings. This means that Syncthing-managed state is no longer inadvertently deleted when applying a NixOS configuration. As a result, settings modified manually through the Syncthing Web UI that are not explicitly defined in your Nix configuration will now persist across rebuilds.

fair enough, thanks for the help, I learnt a lot! Will make this change and push
