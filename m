From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-macsmc-battery: init at 20250713
Date: Tue, 05 Aug 2025 18:32:39 +0000
Message-ID: <431229.c3156184971@nixpkgs.nixlore.dev>
In-Reply-To: <431229@nixpkgs.nixlore.dev>
References: <431229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431229#issuecomment-3156184971
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adds a systemd service and corresponding udev rule to allow for controlling the battery charging thresholds on Apple Silicon Macbooks

No that's definitely not what it is. The kernel drivers allows for setting battery charging threshold to 100/100 or 75/80 (yes these are the only two allowed settings). This udev thing just watches that value and saves to a file. 

Setting the battery threshold via the file should already work, and it's also integrated into stuff like TLP. If you don't use TLP you can use `systemd.tmpfiles`.

So, I think what this does is an imperative persistent configuration and would be better left out from NixOS. Theoretically could be useful on non-NixOS, but anyone really wanting this could probably do with their "host" distro packages.
