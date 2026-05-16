From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Sat, 16 May 2026 18:31:22 +0000
Message-ID: <496325.c4467755120@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#issuecomment-4467755120
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems required to specify the runner labels under `settings.runner.labels`, which is unexpected given that the top level `labels` setting exists.

Looking at the code I expect this is because of switching from `registrationTokenFile` to `settings.server.connections`, when the `registrationTokenFile` is used, the explicit `forgejo-runner register` step does use the top level `labels`.

Simply defaulting `settings.runner.labels` to `labels` seems to be sufficient.

Works great otherwise
