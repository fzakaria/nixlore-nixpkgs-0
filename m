From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: harden systemd service
Date: Sun, 31 Aug 2025 17:39:04 +0000
Message-ID: <438772.c3240297089@nixpkgs.nixlore.dev>
In-Reply-To: <438772@nixpkgs.nixlore.dev>
References: <438772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438772#issuecomment-3240297089
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it will fail, but not for that reason. ReadWritePaths does not change the data available to the service, only the paths that can be written to, so a path written to by nvidia-smi and read by fancontrol should be free and clear. I could have chrotted the service to reduce access even more, but felt this would be likely to start causing issues with setups like yours.

However, I've also specified PrivateTmp = true (which helps reduce the blast radius of issues like [this](https://lix.systems/blog/2025-06-24-lix-cves/)), and this setting _will_ make that file be unavailable for FanControl.

Would a reasonable solution for your use case be to write the file into a different place?
