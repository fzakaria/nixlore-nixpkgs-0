From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 11 Jan 2026 20:36:29 +0000
Message-ID: <440052.c3735734530@nixpkgs.nixlore.dev>
In-Reply-To: <440052@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#issuecomment-3735734530
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lenianiva Are you no longer interested in progressing with this, since you closed it? Just checking before I attempt to open a succession PR. I was excited to have Concourse in nixpkgs

I cannot keep playing this game where one reviewer asks for changes, I make the changes, and I have to find another reviewer who asks for more changes. If there is any guarantee this could be merged as is, I'm happy to reopen the PR.

Moreover, there recently has been some change to the docker tools in nixpkgs which are not present in 25.11. This manifested itself as CI failures (vide https://codeberg.org/aniva/Concourse.nix/issues/2 and https://github.com/orgs/concourse/discussions/9405).

I packaged concourse and fly here in a separate concourse flake: https://codeberg.org/aniva/Concourse.nix . By packaging concourse in a separate flake its also possible to have future Nix integration extensions.

`fly` and `concourse` have the same source repository and therefore could be built in lockstep. This would require a refactoring which folds `fly` into `concourse` (vide Concourse.nix). Doing this likely requires the assistance of @SuperSandro2000
