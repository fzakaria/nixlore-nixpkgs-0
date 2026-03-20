From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: fix build by preserving original filename
Date: Fri, 20 Mar 2026 20:08:07 +0000
Message-ID: <501183.c4100707283@nixpkgs.nixlore.dev>
In-Reply-To: <501183@nixpkgs.nixlore.dev>
References: <501183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501183#issuecomment-4100707283
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why moving it under `$out/libexec/copilot` will preserve the filename yet.

Appears to only work when the filename is `copilot` both for the wrapped executable and the executable called inside the wrapper:

```
makeCWrapper '/nix/store/8kd7zazxaxmgy8j45di11b07mjs12qsm-github-copilot-cli-1.0.4/libexec/copilot' \
    --add-flags '--no-auto-update'
```

That's why two directories are required. Already tried something like:

```
install -Dm755 copilot $out/bin/copilot-unwrapped
makeWrapper $out/bin/copilot-unwrapped $out/bin/copilot \
  --add-flags "--no-auto-update"
```

But that fails with the same error.
