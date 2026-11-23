From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/drupal: passthru tests failure, settings.php isn't writeable
Date: Mon, 23 Nov 2026 01:39:55 +0000
Message-ID: <591849.c7089322621@nixpkgs.nixlore.dev>
In-Reply-To: <591849@nixpkgs.nixlore.dev>
References: <591849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591849#issuecomment-7089322621
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crazy idea: what if we ran the drupal install script during nix's package installation? A database is guaranteed to exist and settings.php can be modified at that time. So you boot up and your website is there. If we use the database credentials as the single source of truth, we could set env variables at that time and include them in the settings file so the database connection resolves.

A big downside is you can't spin up a _new_ nixos macine and install Drupal at the same time because the file system doesn't exist yet, so you can't have user writeable /files. Nixos would probably need to advise the user to set their machine up first, let the file system mount, and then do a rebuild to acquire drupal. Or maybe the service fires after the filesystem mounts and we can get a clear target on the user filesystem? If that's the case, why doesn't it do this already (I need to check)?

Also, we'll need to check to see if an existing database doesn't already exist before doing `dr install`-- that's a lot to ask out of the service, but it might be doable.

Crazy, but it might just work. And it's no crazier than what we're already doing.
