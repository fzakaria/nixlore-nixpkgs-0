From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Fri, 24 Oct 2025 08:06:26 +0000
Message-ID: <439674.c3441690576@nixpkgs.nixlore.dev>
In-Reply-To: <439674@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#issuecomment-3441690576
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it necessary to build the .jar file as well? I have checked a few repositories (most notably lr2oraja and beatoraja, along with smaller repos) on GitHub and they all seem to bundle their own `jportaudio.jar` file. I have opened #439674 which packages jportaudio as well before I found this PR and it works well with lr2oraja-endlessdream
> 
> Before I come to NixOS, I've tried on Arch Linux. In my memory, the portaudio isn't activated before importing the jar file.

For lr2oraja-endlessdream at least, the jportaudio library gets imported from the .jar file in the source code (lr2oraja-endlessdream/lib/jportaudio.jar):
https://github.com/seraxis/lr2oraja-endlessdream/blob/fa7e3c652d9e1789b7e0c38c3364ea9641e94b0c/core/build.gradle.kts#L127

It's only necessary to build the libjportaudio.so file for lr2oraja-endlessdream.
