From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tandoor-recipes: Images don't seem to work by default.
Date: Sun, 10 May 2026 17:32:13 +0000
Message-ID: <493144.c4415904872@nixpkgs.nixlore.dev>
In-Reply-To: <493144@nixpkgs.nixlore.dev>
References: <493144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493144#issuecomment-4415904872
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have it working on my system with some additional setup.

I think i needed to add
```
let mediaDir = "/some/dir";
in
services.tandoor-recipes.extraConfig = {
      ALLOWED_HOSTS = domain;
      # Needed to fix issues in (system.stateVersion < 26.05). We had to manually move these directories.
      MEDIA_ROOT = mediaDir;
}

// whatever other tandoor config you need.
```
Then i have it served behind nginx, but you need some way to server the media directory
```
services.nginx.virtualHosts.${domain}.locations."/media/".alias = "${mediaDir}/";

// whatever nginx other setup you need.
```
