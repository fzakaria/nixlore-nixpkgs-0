From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 18:55:21 +0000
Message-ID: <590890.rc4654416003@nixpkgs.nixlore.dev>
In-Reply-To: <590890.r6007271585@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev> <590890.r6007271585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#discussion_r4654416003
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -9,7 +9,15 @@
> [...]
> +  Complete database migrations on Aurral 2.x before upgrading.
> +  Back up the data directory before upgrading.
> +  To downgrade, restore the pre-upgrade database.
> +  Manage users in the application.
> +  Use the Lidarr plugin for Lidarr integration.
> +  Rename `DOWNLOAD_FOLDER` to `LIBRARY_FOLDER`.
> +  Aurral still supports the deprecated name.
> +  Read the [Aurral 3.0.0 upgrade notes](https://github.com/lklynet/aurral/releases/tag/v3.0.0) for database, authentication, and integration changes.

A general comment on release notes situation here:

---

In my mind, we should not have two separate release note entries (for package and module). Just one - for the module, which is how 99% of users will deploy it anyway - suffice. And we should keep it to minimum necessary not to leave users with a broken setup. _The rest can go._

In this single release note, we would:

1. mention we upgrade from 2.x to 3.x.
2. link to upstream release notes for 3.0.0 for reference.
3. say that `AUTH_PASSWORD` won't work and users should create an admin user in UI prior to upgrade.
4. Mention that users have to be on 2.13 before upgrade. (The current release-26.05 is at 2.10, and the upgrade will stop. We may want to backport the bump up to 2.13 in release-26.05 to make the migration path smoother. And since 2.13 drops some functionality, we may want to introduce a separate aurral_213 derivation on release-26.05 just to support this migration.)
