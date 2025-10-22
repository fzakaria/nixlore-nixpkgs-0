From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Wed, 22 Oct 2025 18:07:56 +0000
Message-ID: <437073.c3433590181@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#issuecomment-3433590181
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again I'll have to follow up on this when I'm at my laptop, but I'd really prefer not to force `extraFiles`. `dynamic.dir` and `dynamic.file are basically just mapped to options in the static config, so it doesn't make sense to force users to a single method. There's already emphasis on `extraFiles` as the recommended method, but users shouldn't be forced to change their methods because of it. Some people might want to keep using a config file from a dockerized installation, or a directory full of them - it's supported upstream, so why arbitrarily limit that?

Couple other things for the todo list:
- we need to ensure that `dynamic.file` is accessible, I believe only `dynamic.dir`is added to `readonlypaths` at the moment.
- Writing some nixos tests to verify that configurations are loaded correctly might be a good idea. They may not be as useful on an ongoing basis (the file provider is unlikely to change significantly), but it may be helpful to have the test framework in place in case bug reports start coming in once this gets merged. 
  - I'm thinking just a simple proxy and then query the API to ensure the config is loaded
- Again regarding the different config methods, it might be helpful to create a compatibility matrix so we're all on the same page about what assertions to make and edge cases we need to catch regarding dynamic, static, and plugins

Other random thought:
- `dynamic.settings` should probably be set to a path under `/run` in the static config so it can be reloaded similar to extraFiles, and just symlink the store path there
