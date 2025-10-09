From: "jdelkins" <jdelkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-containers: config.containers.<name>.interfaces should allow for "host0:cont0" format
Date: Thu, 09 Oct 2025 04:35:06 +0000
Message-ID: <450165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450165
X-GitHub-Login: jdelkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-npawn allows for specifying the internal container name of an assigned interface using the host:container format. When setting up the container's systemd service, if the container is set to autoStart, it adds Wants= and After= references to the sysfs location of the unparsed interface name, which of course doesn't exist in the host:cont format. The following line is the culprit. If the interface name contains a colon, it should take only the first (host) part of the interface name.

https://github.com/NixOS/nixpkgs/blob/aacf3787d7bcc4046f05876d10d4463485fcfca8/nixos/modules/virtualisation/nixos-containers.nix#L1053

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450165
