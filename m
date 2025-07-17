From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: Update Gemfile to 6.0.6
Date: Thu, 17 Jul 2025 11:41:02 +0000
Message-ID: <426068.c3083734637@nixpkgs.nixlore.dev>
In-Reply-To: <426068@nixpkgs.nixlore.dev>
References: <426068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426068#issuecomment-3083734637
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the other PR I was wondering "How do I properly review gemfile updates?", but then didn't follow up on that. But now I'd like to know: What do I need to do to validate this?

1. Bump Redmine version in package.nix
2. Copy over Gemfile from its related git tag (see [here](https://github.com/redmine/redmine/blob/6.0.6/Gemfile))
3. Do some adjustments to the Gemfile
  - Add webrick gem
  - Add mri platform to the ffi gem
  - Drop the conditions from the database adapter block and just install all of them (except Microsoft SQL server)
4. Run the update.sh script
