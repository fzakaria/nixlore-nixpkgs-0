From: "abhin4v" <abhin4v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.8 -> 4.7.2
Date: Fri, 21 Aug 2026 03:57:25 +0000
Message-ID: <554800.c5365005595@nixpkgs.nixlore.dev>
In-Reply-To: <554800@nixpkgs.nixlore.dev>
References: <554800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554800#issuecomment-5365005595
X-GitHub-Login: abhin4v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen the [module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/mastodon.nix) code should be changed to add `SKIP_POST_DEPLOYMENT_MIGRATIONS=true` before the `rails db:migrate` line so that only pre deployment migrations are run. Otherwise the mastodon-init-db service will require hours to complete and may be timed out by systemd. At best this may cause long downtime, at worst a corrupted database. This is from the release note [upgrade instructions](https://github.com/mastodon/mastodon/releases/tag/v4.7.0#:~:text=Non%2DDocker).
