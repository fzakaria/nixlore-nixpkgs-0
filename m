From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.video: Fix build & install
Date: Mon, 24 Nov 2025 16:23:18 +0000
Message-ID: <458729.c3571636955@nixpkgs.nixlore.dev>
In-Reply-To: <458729@nixpkgs.nixlore.dev>
References: <458729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458729#issuecomment-3571636955
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't pushed it yet, sorry. I was swamped with work last week. The item I wanted to investigate was why `pkg.ffmpeg` does not work but `pkg.ffmpeg_7` does.

I just checked and I got my answer.
```
$ nix search nixpkgs#ffmpeg ^
* legacyPackages.x86_64-linux.ffmpeg (8.0)
  Complete, cross-platform solution to record, convert and stream audio and video

$ nix search nixpkgs#ffmpeg_7 ^
* legacyPackages.x86_64-linux.ffmpeg_7 (7.1.2)
  Complete, cross-platform solution to record, convert and stream audio and video
  ```
  
  I'll make the commit and push soon.
