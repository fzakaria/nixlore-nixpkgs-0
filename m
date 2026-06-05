From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Fri, 05 Jun 2026 14:03:41 +0000
Message-ID: <526821.rc3363161777@nixpkgs.nixlore.dev>
In-Reply-To: <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3363161777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -20,6 +20,8 @@
>  
>  - Python 2 has been removed from the top-level package set, as it is long past end-of-life. The `python2`, `python27`, `python2Full`, `python27Full`, `python2Packages`, and `python27Packages` attributes, along with the legacy `python`, `pythonFull`, and `pythonPackages` aliases, now throw an error directing you to `python3`. The `isPy2` and `isPy27` package flags have been removed accordingly. The only remaining Python 2 interpreter is vendored inside the `resholve` package for its `oil` dependency and is not exposed for general use.
>  
> +- When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default. The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled to avoid slowing down reverse hostname lookups. See [#291108](https://github.com/NixOS/nixpkgs/issues/291108) for details.

```suggestion
- When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default. The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled to avoid slowing down reverse hostname lookups.
```
