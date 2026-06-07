From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qui: serve config from the Nix store
Date: Sun, 07 Jun 2026 08:28:10 +0000
Message-ID: <525437.c4641945752@nixpkgs.nixlore.dev>
In-Reply-To: <525437@nixpkgs.nixlore.dev>
References: <525437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525437#issuecomment-4641945752
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the extensive explanation. Now I see that `dataDir` is necessary to make passing a file to  `--config-dir` work. You did already explain it in the original post as well, I just noticed.

What makes me doubt if passing a file to `--config-dir` is the way to go, aside from strange semantics, is that it is there for backward compatibility, according to the [docs](https://getqui.com/docs/configuration/reference#config-file-location).

So the main issues this PR tries to solve is:
- Remove `install` dependency
- Block imperative changes, by making the config read only.

To understand things a little better, would a symlink to the nix store also create a 400 error? I would guess so, since the source is read only.

The env var way also seems interesting and more aligned with the module system. Do you see a way to switch to that without breaking all current configurations?
