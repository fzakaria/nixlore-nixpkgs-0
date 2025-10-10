From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nvidia driver backports [buildregression fix] [release-25.05]
Date: Fri, 10 Oct 2025 18:00:31 +0000
Message-ID: <447560.c3391564501@nixpkgs.nixlore.dev>
In-Reply-To: <447560@nixpkgs.nixlore.dev>
References: <447560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447560#issuecomment-3391564501
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Arguably `latest` should always be backported but production probably not (when the driver line of production diverges, that is; minor and patch updates to the same driver line should of course be backported).

Personally I think minor and patch releases should be backported. However they all still have the issue that it currently upgrades userland disconnected from the kernel driver which doesn't work.

I'm considering an indirection like `/run/opengl-driver -> /run/nvidia-user/current -> /run/nvidia-user/{version}` where the `current -> {version}` symlink is managed by udev. And the `{version}` symlink gets updated by the switch-configuration/tmpfiles.
