From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devmem2: drop
Date: Fri, 24 Jul 2026 11:22:34 +0000
Message-ID: <545198.c5069297114@nixpkgs.nixlore.dev>
In-Reply-To: <545198@nixpkgs.nixlore.dev>
References: <545198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545198#issuecomment-5069297114
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw if you want to add only devmem to your `environment.systemPackages` you can make a single symlink thingy

```
(pkgs.linkFarm "busybox-devmem-${pkgs.busybox.version}" [
  {
    name = "bin/devmem";
    path = lib.getExe pkgs.busybox;
  }
])
```
