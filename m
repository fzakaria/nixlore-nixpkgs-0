From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sat, 28 Nov 2026 10:14:49 +0000
Message-ID: <576051.c7237770274@nixpkgs.nixlore.dev>
In-Reply-To: <576051@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#issuecomment-7237770274
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll fix the commit message that seems to fail the check if the PR gets accepted, since I'll have to squash commits then anyway.

Looking into the existing oauth2-proxy module, I prefer the `settings` pattern used in this PR, which uses `formats.TOML` to expose direct configuration of all `oauth2-proxy` options, including future additions and provider-specific options, without splitting this up into `extraConfig` and the camelCase mapping. This also seems to be the style preferred in other modules I encountered lately.

If we were to take over the existing module, I think these are our options:
a) simply add the existing module's options to this module and merge them to retain backwards-compabitility, or
b) replace this PR's `settings` interface and keep only the existing module's, or
c) do a), but show a warning about the change, and at some point after a grace period (next release?) remove the existing module's interface and only use this PR's interface going forward.

Personally, I would prefer c), which is also what I would be willing to maintain. Or, of course, we keep the existing module and add this one extra, as the PR currently does. Your call.
