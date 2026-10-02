From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Fri, 02 Oct 2026 18:20:23 +0000
Message-ID: <554503.c5958621534@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#issuecomment-5958621534
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I did some debugging. To get darwin support working, we basically have two options:

1. Update to an unstable version (the latest unstable worked fine for me on darwin).
2. Apply this via patch, assuming it's compatible: https://github.com/Helion-Engine/Helion/pull/1755

I'm not super familiar with dotnet packages, so I'm not sure which approach is preferred here. For my unstable test, I followed the INSTALL.adoc file to set the runtimeId, and used lib.optionals stdenv.hostPlatform.isLinux to filter the Linux-only dependencies.

Feel free to ping me if you decide to go that route, I'm happy to test it out! If you prefer not to use an unstable version right now, I'll add this to my darwin backlog so we can revisit it once a new stable release is available.
