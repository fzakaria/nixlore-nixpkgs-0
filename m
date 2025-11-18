From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.elisa: Allow building without libVLC
Date: Tue, 18 Nov 2025 18:09:12 +0000
Message-ID: <462799.c3548941291@nixpkgs.nixlore.dev>
In-Reply-To: <462799@nixpkgs.nixlore.dev>
References: <462799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462799#issuecomment-3548941291
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > anecdotally, it's giving me better performance than Elisa's VLC-based backend was
> 
> Out of curiosity, what do you mean by this?

Under heavy CPU load, the VLC backend will often change the pitch of the audio slightly in order to avoid dropping audio samples. This happens to me often when I'm compiling things, and I find it annoying. I thought I saw a bug filed for this somewhere, but now I can't find it... [some users have also reported pitch changing happening when they seek through a playing song](https://bugs.kde.org/show_bug.cgi?id=485108), though, which is the same effect. The qtmultimedia-provided ffmpeg backend instead will just drop audio samples to keep up when necessary, and doesn't seem to manipulate the speed and pitch like the VLC backend does at times.
