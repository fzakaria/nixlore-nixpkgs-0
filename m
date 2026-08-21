From: "abhin4v" <abhin4v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.8 -> 4.7.2
Date: Fri, 21 Aug 2026 14:25:16 +0000
Message-ID: <554800.c5371190963@nixpkgs.nixlore.dev>
In-Reply-To: <554800@nixpkgs.nixlore.dev>
References: <554800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554800#issuecomment-5371190963
X-GitHub-Login: abhin4v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an option. Alternatively, we can change the mastodon-init-db service to run only pre migrations by adding `SKIP_POST_DEPLOYMENT_MIGRATIONS=true` before `rails db:migrate`, and create a mastodon-db-migrate one-shot service that runs automatically after mastodon-init-db service, with exactly same content except the env var. I suspect now that Mastodon has this capability of pre and post migrations, they are going to use it in future versions too.
