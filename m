From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ssh-generator
Date: Fri, 10 Apr 2026 01:37:35 +0000
Message-ID: <506755.r4086578763@nixpkgs.nixlore.dev>
In-Reply-To: <506755@nixpkgs.nixlore.dev>
References: <506755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506755#pullrequestreview-4086578763
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This shouldn't need to be a patch to the systemd packge. Instead, you should be able to set something like the following to achieve the same result:

```nix
systemd.sockets.sshd-vsock = {
  overrideStrategy = "asDropin";
  serviceConfig.ExecStart = "${config.systemd.package}..."
};
```
