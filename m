From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv is incompatible with ProtectKernelTunables, ProtectKernelLogs and ProtectHostname systemd settings
Date: Tue, 06 Jan 2026 12:49:16 +0000
Message-ID: <477428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477428
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildFHSEnv uses `bwrap --proc /proc` which doesn't work if you're running inside a systemd unit with ProtectKernelTunables, ProtectKernelLogs or ProtectHostname set because those remount parts of `/proc`, so bwrap will fail with: `bwrap: Can't mount proc on /newroot/proc: Operation not permitted`

I ran into this because I wanted to run a buildFHSEnv-wrapped program inside a github runner which sets those options, so I had to set them all to false and then it worked. I'm not sure what the best fix for this is, perhaps an option to bind mount /proc inside of using the `--proc` flag

* NixOS version: 25.11
* nixpkgs version: 64049ca74d63e971b627b5f3178d95642e61cedd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477428
