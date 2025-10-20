From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.10.7 -> 10.11.0
Date: Mon, 20 Oct 2025 12:12:50 +0000
Message-ID: <453777.r3356242537@nixpkgs.nixlore.dev>
In-Reply-To: <453777@nixpkgs.nixlore.dev>
References: <453777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453777#pullrequestreview-3356242537
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reading the release notes, it sounds like the upgrade is very risky, depending on how messed-up people's libraries are (and risky in a way that is hard to de-risk on the nixpkgs side).

Quoting the relevant passages from the release notes:
* "You MUST be running Jellyfin 10.10.7 before upgrading to 10.11.0!" - means a direct upgrade from an older version of a nixos system (e.g., 24.05 has jellyfin 10.9.11, but even nixos-unstable from February of this year) to the current version will result in a failed migration.
* "The initial upgrade will include MULTIPLE LONG-RUNNING MIGRATIONS that may take up to several hours depending on your library size and state. DO NOT CANCEL OR INTERRUPT THE SYSTEM during these migrations; let them run overnight if possible on very large libraries." - When I read that, I think users of the package need a choice in when to opt into that upgrade.

It sounds like this is an upgrade in the same kind of shape as a major version bump in postgresql or other database system would be. I'd suggest the following:
* Add a jellyfin_10_10 package that allows pinning the pre-migration version for operators
* In that jellyfin service startup script, record the version last run
* Add a ExecStartPre script to the jellyfin service to check if a `library.db` file without a `jellyfin.db` file is present in the data directory, and refuse to start unless the previous version was 10.10.7

I think that should at least prevent the most dangerous situations from occurring... being able to opt into the 10.11 upgrade at will might still be a bit tricky, but it can at least be done, if you as an operator notice that 10.11 is being built.
