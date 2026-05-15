From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Fri, 15 May 2026 01:02:11 +0000
Message-ID: <519655.c4455961270@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4455961270
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update:

1. `INCLUDE_FOR_DYNACONF` has an upstream bug where it only merges top level keys in the config and doesn't deep merge. I didn't notice when running the first few tests, but, for example, `services.bazarr.settings.general.auto_update = false` clobbers the whole `general` dict on every restart.
2. Re-tracing through dynaconf's source, it looks like you can avoid the case bug from the first implementation by just making all env-vars lower case like `DYNACONF_general__auto_update`.

So I think reverting is the right call along with the using lowercase everywhere. I can still add some custom logic to handle `_secret` markers, `LoadCredentials`, etc.

Sorry for the churn. I will run through a load more tests before force-pushing again.
