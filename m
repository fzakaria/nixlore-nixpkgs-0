From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owntracks-frontend: init at 2.15.3
Date: Wed, 01 Apr 2026 13:56:03 +0000
Message-ID: <503243.c4170285041@nixpkgs.nixlore.dev>
In-Reply-To: <503243@nixpkgs.nixlore.dev>
References: <503243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503243#issuecomment-4170285041
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, I didn't think about the rebuild on every change.

However, this package is just a collection of static HTML/CSS/JS files, so it doesn't make much sense to create a NixOS module for it. Instead it's meant to be served by some other web server (Nginx, Apache etc.), so the custom config can be specified via the web server.

I've removed the custom config logic and included the upstream default as `config.js` (so that the package isn't broken out-of-the-box), and updated the comment with an example of how to customize the config in Nginx. What do you think @phaer?

(Made a new commit for easier reviewing, but I'm happy to rebase/squash later)

(The CI failure was just a formatting issue which I've now fixed)
