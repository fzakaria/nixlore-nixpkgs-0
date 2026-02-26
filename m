From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Thu, 26 Feb 2026 11:25:30 +0000
Message-ID: <492242.r3860230380@nixpkgs.nixlore.dev>
In-Reply-To: <492242@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#pullrequestreview-3860230380
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately it looks like KSA now assumes that it can write relative to its executable path

It works fine for me and writes stuff into `$(xdg-user-dir DOCUMENTS)/My Games`, this is how I setup XDG dirs:
```nix
environment.systemPackages = [pkgs.xdg-user-dirs];
environment.etc."xdg/user-dirs.defaults".text = ''
  DESKTOP=xdg/desktop
  DOWNLOAD=downloads
  TEMPLATES=xdg/templates
  PUBLICSHARE=xdg/public
  DOCUMENTS=xdg/documents
  MUSIC=xdg/music
  PICTURES=xdg/photos
  VIDEOS=xdg/video
'';
```
Still would be nice if KSA wrote into `~/.local/share` instead of trying use the documents dir, though.
