From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: extend PATH with config instead of overriding
Date: Wed, 25 Feb 2026 08:59:39 +0000
Message-ID: <491409.c3957783413@nixpkgs.nixlore.dev>
In-Reply-To: <491409@nixpkgs.nixlore.dev>
References: <491409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491409#issuecomment-3957783413
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nikstur doesn't this issue imply that things are going to break when we remove the patch that causes generators to get the manager's environment? Isn't that patch the only reason this PR fixes the issue correctly?

This PR is basically a stopgap solution so that master works again. What broke here was that the default path (which we set via 0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch) was not propagated to other systemd binaries (here systemd-run) because we have overridden it here.

Once we drop `0013-inherit-systemd-environment-when-calling-generators.patch` we would only need to add `config.systemd.package` to the generatorPath to gain access to these paths again. However, I don't think the generators currently need any binaries from the systemd package itself.
