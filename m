From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rutorrent: rutorrent big torrent file not working
Date: Sun, 21 Sep 2025 11:37:24 +0000
Message-ID: <444930.c3315938262@nixpkgs.nixlore.dev>
In-Reply-To: <444930@nixpkgs.nixlore.dev>
References: <444930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444930#issuecomment-3315938262
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this behavior doesn't stem from rtorrent & rutorrent but rather its the default configuration `services.phpfpm` has regarding `upload_max_filesize` and `post_max_size`. Simply increase the limits and it should work.

In my case I've set them to

```nix
{
services.phpfpm.phpOptions = ''
  upload_max_filesize = 64M
  max_file_uploads = 200
  post_max_size = 128M
'';
}
```

but feel free to set them to whatever you like as long as it fixes your issue :3
