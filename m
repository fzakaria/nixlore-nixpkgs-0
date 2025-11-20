From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beesd: service start fails with: `line 18: realpath: command not found`
Date: Thu, 20 Nov 2025 18:31:38 +0000
Message-ID: <463320.c3559475561@nixpkgs.nixlore.dev>
In-Reply-To: <463320@nixpkgs.nixlore.dev>
References: <463320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463320#issuecomment-3559475561
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my entire config for bees:
```
{
  services.beesd.filesystems."root" = {
    extraOptions = [ "--thread-factor" "0.5" ];
    spec = "/dev/mapper/root";
    hashTableSizeMB = 2048;
  };
}
```
(and no I didn't forget anything):
```
grep -r bees
.git/logs/refs/heads/main:35bc5b13fa0781d8747222e2a9fad728edefca4b 5de8bae74a4c1e56970bc384422d7203b54dd179 C0D3 M4513R <28912031+C0D3-M4513R@users.noreply.github.com> 1732638350 +0100	commit: add bees dedupe
.git/logs/refs/heads/main:5de8bae74a4c1e56970bc384422d7203b54dd179 5e9d72790baa3ea7fc1da970eb10633b57c626bb C0D3 M4513R <28912031+C0D3-M4513R@users.noreply.github.com> 1732638488 +0100	commit (amend): add bees dedupe
.git/logs/refs/heads/main:5e9d72790baa3ea7fc1da970eb10633b57c626bb d5833cef381ccf489f64c14be019c94387a867f8 C0D3 M4513R <28912031+C0D3-M4513R@users.noreply.github.com> 1732638513 +0100	commit (amend): add bees dedupe
.git/logs/HEAD:35bc5b13fa0781d8747222e2a9fad728edefca4b 5de8bae74a4c1e56970bc384422d7203b54dd179 C0D3 M4513R <28912031+C0D3-M4513R@users.noreply.github.com> 1732638350 +0100	commit: add bees dedupe
.git/logs/HEAD:5de8bae74a4c1e56970bc384422d7203b54dd179 5e9d72790baa3ea7fc1da970eb10633b57c626bb C0D3 M4513R <28912031+C0D3-M4513R@users.noreply.github.com> 1732638488 +0100	commit (amend): add bees dedupe
.git/logs/HEAD:5e9d72790baa3ea7fc1da970eb10633b57c626bb d5833cef381ccf489f64c14be019c94387a867f8 C0D3 M4513R <28912031+C0D3-M4513R@users.noreply.github.com> 1732638513 +0100	commit (amend): add bees dedupe
dedupe.nix:  services.beesd.filesystems."root" = {
```
I have no idea, why it's firing `/sbin/beesd` directly.

I attached `/nix/store/fvx9zyh01mndjl5appn0wjkj2zfacd39-bees-0.10/sbin/bees{d,-service-wrapper}` and `/etc/systemd/system/beesd@.service`, which is identical to `/nix/store/fvx9zyh01mndjl5appn0wjkj2zfacd39-bees-0.10/etc/systemd/system/beesd@.service` (postfixed with .txt, because github file-extension limitations).
(there are no systemd drop-in overrides for some reason, when checking with `systemctl cat beesd@`. Even when checking with the full `beesd@c8ceb701-9eb1-434d-beb3-79f8bc2030fd`)

[beesd@.service.txt](https://github.com/user-attachments/files/23660618/beesd%40.service.txt)
[bees-service-wrapper.txt](https://github.com/user-attachments/files/23660617/bees-service-wrapper.txt)
[beesd.txt](https://github.com/user-attachments/files/23660616/beesd.txt)
