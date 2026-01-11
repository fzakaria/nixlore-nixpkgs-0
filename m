From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 12:11:36 +0000
Message-ID: <475836.c3734471720@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3734471720
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a note: In Radicle itself, we're looking to support systemd credentials more directly soon, see https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/patches/cfbc8ab4edd0eddb24e56a7ce56a1a0f6d2d3d39

Right thanks for the heads up. That's a timely change as it exposes a bit of a complication which I was half hoping to paper over for now, which is that of course the typical "systemd way" of consuming these creds---in most cases---is for a service to define well-known names of creds that it understands how to process. But the way we do it here is to allow the user to name the provided credential however they'd like.

Any thoughts on how you were going to tackle this change in nixpkgs? I think you'd have had to make a backwards-incompatible change to the module options regardless, so maybe we should bite the bullet and do that here (assuming the change can be forward-compatible with the new radicle creds mechanism, which seems straightforward enough).

Unless you already had plans and I'm stepping on your toes.

We could continue to allow to configure the full `id:path` and validate that `id` matches the expected one, but this is redundant and provides a whole degree of freedom that's pointless and can only break things.

Alternatively maybe I will try changing it so that the config never accepts colon separated `id:path` and only accepts a path. So you could do `apsswordFile = "PATH";` or `passwordFile.loadEncrypted = "PATH";`. Or maybe if you wanted not to specify a path and to use systemd's lookup behaviour---as if using just the ID in the systems setting---then `passwordFile.loadEncrypted = true`.
