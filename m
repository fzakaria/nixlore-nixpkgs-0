From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 2.0.4 -> 2.1.0
Date: Wed, 13 May 2026 18:59:42 +0000
Message-ID: <519537.r4284564304@nixpkgs.nixlore.dev>
In-Reply-To: <519537@nixpkgs.nixlore.dev>
References: <519537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519537#pullrequestreview-4284564304
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice! Seems to work, although I _do_ get one error during startup (it's more of a warning, I suppose, because the app works as usual):
```
/nix/store/qnp2r5wrh8qr0x1cmlbxnh3527fd5d30-pcloud-2.1.0/app/pcloud: line 53: compgen: command not found
```
It's caused by this function inside the pcloud runner:
```
sanitize_runtime_environment() {
  # ...

  for ENV_NAME in $(compgen -v); do # <-
    # ...
  done
}
```
... and can be solved by adding `bashInteractive` to `buildInputs`.

Could you do that? Then we should be good to merge!
