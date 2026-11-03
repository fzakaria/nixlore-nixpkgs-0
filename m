From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: fix hash
Date: Tue, 03 Nov 2026 15:04:08 +0000
Message-ID: <582675.c6607284467@nixpkgs.nixlore.dev>
In-Reply-To: <582675@nixpkgs.nixlore.dev>
References: <582675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582675#issuecomment-6607284467
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative to `--libc="*"` is a platform-dependent hash:

```diff
-      outputHash = "sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=";
+      outputHash =
+        if stdenv.hostPlatform.isDarwin
+        then "sha256-dIveiaiPFGSItwLyeMuPDxTE9gpvvnlTCB/+nG24qCc="
+        else "sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=";
```

`prx9` is the x86_64-linux output, `dIve` is the aarch64-darwin output from #582673. This keeps the Linux tree smaller and matches upstream's `nix/node_modules.nix`, but Linux and Darwin get separate store paths. A musl Linux build needs a third hash. `aarch64-linux` is untested; it should be `prx9` because `--cpu="*"` is set.
