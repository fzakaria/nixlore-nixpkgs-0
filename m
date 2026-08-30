From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Sun, 30 Aug 2026 01:19:49 +0000
Message-ID: <545384.rc3888152460@nixpkgs.nixlore.dev>
In-Reply-To: <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev> <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#discussion_r3888152460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -85,6 +85,8 @@
>  
>  - When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
>  
> +- Lidarr's systemd unit hardening now requires that directories owned by Lidarr are passed to `services.lidarr.libraryPaths`, and directories not managed by Lidarr are passed to `systemd.services.lidarr.serviceConfig.BindReadOnlyPaths` or `systemd.services.lidarr.serviceConfig.BindPaths`.

Can we remove this over the top hardening again? There are many options being enabled in this PR that will already get us very far, but this will just break many installations and it will make using the module rather awkward as lidarr is primarily configured through the UI, especially the media management part, or at least the documentation is not talking about that part https://wiki.servarr.com/lidarr/environment-variables
