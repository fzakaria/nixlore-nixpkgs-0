From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Fri, 04 Sep 2026 19:56:14 +0000
Message-ID: <545384.rc3937483695@nixpkgs.nixlore.dev>
In-Reply-To: <545384.rc3888152460@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev> <545384.rc3888152460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#discussion_r3937483695
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -85,6 +85,8 @@
>  
>  - When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
>  
> +- Lidarr's systemd unit hardening now requires that directories owned by Lidarr are passed to `services.lidarr.libraryPaths`, and directories not managed by Lidarr are passed to `systemd.services.lidarr.serviceConfig.BindReadOnlyPaths` or `systemd.services.lidarr.serviceConfig.BindPaths`.

Regardless of what happens, the users must declare what paths the daemon has access to. So might as well stick it in a chroot.
