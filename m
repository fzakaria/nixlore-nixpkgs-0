From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildComposerProject2: all FODs broken
Date: Sun, 12 Oct 2025 16:49:17 +0000
Message-ID: <451395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451395
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, apparently, one must not update `composer`, since it'd break `buildComposerProject2` because of: https://github.com/NixOS/nixpkgs/pull/451148#issuecomment-3393703743

After a quick glance at `buildComposerProject`, this doesn't seem affected. To me, this makes `buildComposerProject2` the significantly inferior implementation.

The question for @nixos/php is now to discuss, how to move forward?

* Reconsider the deprecation of `buildComposerProject` (honestly, we have an inherently non-reproducible builder, I don't really see how this is better?)
* Implement some kind of check whether the generated files will change and recreate all FOD hashes (this should be happening automatically and with a check if nothing else has changed).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451395
