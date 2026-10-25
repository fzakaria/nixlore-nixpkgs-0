From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kopf: fix src hash
Date: Sun, 25 Oct 2026 20:05:47 +0000
Message-ID: <578509.rc4372211544@nixpkgs.nixlore.dev>
In-Reply-To: <578509.patch.102da8e577f2@nixpkgs.nixlore.dev>
References: <578509@nixpkgs.nixlore.dev> <578509.patch.102da8e577f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578509#discussion_r4372211544
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix

```suggestion
  ++ lib.optional stdenv.hostPlatform.isDarwin [
    "tests/posting/test_threadsafety.py"
    "tests/running/test_spawn_tasks.py"
  ];
```
Add this test skip, it should fix the build failure on `darwin`
