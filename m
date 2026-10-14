From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: enable structuredAttrs
Date: Wed, 14 Oct 2026 11:19:00 +0000
Message-ID: <573802.c6167142950@nixpkgs.nixlore.dev>
In-Reply-To: <573802@nixpkgs.nixlore.dev>
References: <573802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573802#issuecomment-6167142950
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM, but I cannot test build (nixpkgs-review) this because of too much that depends on it 😆

If you build just `cargo-c` prior to this and with this commit and run `nix store make-content-addressed` on both, they should produce identical store paths. This way you can manually do the early cutoff that would happen if we had ca-derivations and conclude that that everything downstream should not change in any significant way because of this change.

```
$ nix store make-content-addressed ./result.cargo-c.{pre,post}
rewrote '/nix/store/3a4l8j0vzrl4i2jvhwq0n37pr93gziif-cargo-c-0.10.22' to '/nix/store/dl9dqay3gfbqhwn46d9d474q8m7h8wb0-cargo-c-0.10.22'
rewrote '/nix/store/w03cgzw5ws2acg18z3j0z9n925r463kg-cargo-c-0.10.22' to '/nix/store/dl9dqay3gfbqhwn46d9d474q8m7h8wb0-cargo-c-0.10.22'
```
