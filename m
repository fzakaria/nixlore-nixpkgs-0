From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/command-not-found: crashes with missing programs.sqlite on flake-based setups
Date: Thu, 17 Sep 2026 21:41:59 +0000
Message-ID: <564286.c5721625798@nixpkgs.nixlore.dev>
In-Reply-To: <564286@nixpkgs.nixlore.dev>
References: <564286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564286#issuecomment-5721625798
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a good idea to fix that, but also another tip for all flake users is to switch off of the GitHub flake url and instead use the tarball. Essentially:

```diff
# flake.nix
{
  inputs = {
-   nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
+   nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  };
}
```

This has the added benefit that `programs.sqlite` is a real file that can be accessed by `command-not-found.dbPath`, and it's also just better to use to avoid GitHub's terrible uptime in recent weeks. As another bonus, it's also slightly smaller because of better compression.
