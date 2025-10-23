From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.10.7 -> 10.11.0
Date: Thu, 23 Oct 2025 16:45:07 +0000
Message-ID: <453777.c3438045346@nixpkgs.nixlore.dev>
In-Reply-To: <453777@nixpkgs.nixlore.dev>
References: <453777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453777#issuecomment-3438045346
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble finding a proper way of finding out the previous deployed version of Jellyfin for adding the migration check.

Turns out the only location where Jellyfin writes its version number is in the log files when Jellyfin starts, which is quite error prone to parse (logs might be rotated since Jellyfin started).

I thought I could use the migration data in `jellyfin.db`, but the project didn't add any database migration between 10.10.6 and 10.10.7.

I don't think it's a good idea to backport a PR in nixos-25.05 that writes the version number to a file, because users might not be up-to-date on nixos-25.05 when making the 25.11 upgrade…

If anyone has any ideas, I'd appreciate it.
