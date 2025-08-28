From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Thu, 28 Aug 2025 18:30:46 +0000
Message-ID: <437667.c3234534551@nixpkgs.nixlore.dev>
In-Reply-To: <437667@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#issuecomment-3234534551
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a way yes this is not fixing everything:

- If a single instance is declared with the default, the change is compatible.
- If multiple instances are declared with the **current** default, this is a misconfiguration.
- If multiple instances are declared with multiple runtime directories, this is what the change is fixing.

>     1. Add an option that would change what the default location is (e.g. `instancedRuntime = true`) and have some warnings/asserts based on whatever default setting we set for it

This would make the configuration of the module even more complex.

>     2. Base the defaults off of `system.stateVersion` maybe?

We could introduce a migration indeed.
For the current version and below we can log a warning: the default is going to change to `/run/anubis/<instance name>` and at the next release it's going to apply.

>     3. Hope nobody is hard-coding the socket location into nginx or the like, and make the silent breaking change anyways

IIRC you hardcoded it and that's what I did too when setting up Anubis :D

>     4. Don't change the defaults at all, not addressing the issue (this PR as-is)

Idea 2. will allow users to leave `BIND` and `METRICS_BIND` to their default, that would be a great addition.
I believe the two changes (i.e. this one and migrating the default `BIND` and `METRICS_BIND`) are orthogonal changes.
Do you see any issue of moving forward with this change in parallel of migrating the default `BIND` and `METRICS_BIND`?
