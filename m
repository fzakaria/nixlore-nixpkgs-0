From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/deshaw: handle team with external membership
Date: Mon, 12 Jan 2026 07:35:05 +0000
Message-ID: <478844.c3737225166@nixpkgs.nixlore.dev>
In-Reply-To: <478844@nixpkgs.nixlore.dev>
References: <478844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478844#issuecomment-3737225166
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to see the core team actively sorting things out :)

---

My concern with this change is that many packages will be orphaned. Of the to-be-orphaned packages, here's a subset of packages (26/38) that are still of significance to us:

collapsible
- [`dcgm`](https://github.com/NixOS/nixpkgs/blob/aca8e67997d3195aeb603b8808da6f464741c13e/pkgs/by-name/dc/dcgm/package.nix)
- [`memcached-exporter`](https://github.com/NixOS/nixpkgs/blob/aca8e67997d3195aeb603b8808da6f464741c13e/pkgs/by-name/me/memcached-exporter/package.nix)
- [`patroni`](https://github.com/NixOS/nixpkgs/blob/60129e79071ad87a82a72e283b5e240694982230/pkgs/by-name/pa/patroni/package.nix)
- [`procfd`](https://github.com/NixOS/nixpkgs/blob/60129e79071ad87a82a72e283b5e240694982230/pkgs/by-name/pr/procfd/package.nix)
- [`prometheus-dcgm-exporter`](https://github.com/NixOS/nixpkgs/blob/60129e79071ad87a82a72e283b5e240694982230/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix)
- [`prometheus-elasticsearch-exporter`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/by-name/pr/prometheus-elasticsearch-exporter/package.nix)
- [`remctl`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/by-name/re/remctl/package.nix)
- [`python3Packages.datefinder`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/development/python-modules/datefinder/default.nix)
- [`python3Packages.jenkinsapi`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/development/python-modules/jenkinsapi/default.nix)
- [`python3Packages.krb5`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/development/python-modules/krb5/default.nix)
- [`python3Packages.ydiff`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/development/python-modules/ydiff/default.nix)
- [`nginxModules.spnego-http-auth`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/servers/http/nginx/modules.nix)
- [`perlPackages.BSDResource`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.ConfigIniFiles`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.FileFnMatch`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.FileGrep`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.FilePid`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.FileTail`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.FileTouch`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.Git`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.GSSAPI`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.LinuxACL`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.MailSendmail`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.NetZooKeeper`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.ParsePlainConfig`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)
- [`perlPackages.POE`](https://github.com/NixOS/nixpkgs/blob/bfe4f06747d7d2215481862b2975d39559ae90e5/pkgs/top-level/perl-packages.nix)

I propose retaining me and @de11n as maintainers for these packages and dropping for the rest. I'll defer final say to @de11n.

> Clarify that the team is dedicated to maintenance of software maintained upstream by a certain organization, but is open to all contributors. For example, `lib.teams.jetbrains` and `lib.teams.qt-kde` handle maintenance of JetBrains IDEs and KDE software, but have no expectation that members are affiliated with those organizations, even though some may be.

`procfd` is the only package we maintain that could fall under this category. We could retain `teams.deshaw` as maintainers that maintain the expressions of the `deshaw` GitHub org, but I'm not sure how much value that would provide.
