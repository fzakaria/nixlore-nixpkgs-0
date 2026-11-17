From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: Remove `default = "auto"` from `fsType`
Date: Tue, 17 Nov 2026 04:37:51 +0000
Message-ID: <444829.c6938503619@nixpkgs.nixlore.dev>
In-Reply-To: <444829@nixpkgs.nixlore.dev>
References: <444829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444829#issuecomment-6938503619
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think we should make that clear in the release notes? Right now the PR only updates the release notes to say that the usage of `fsType = "auto"` is 'discouraged', but I think it should instead say "should not be used because it can cause a failure to boot"

@Frontear Excellent idea!

> It will be the systemd-initrd-by-default PR that makes it more of an issue by resulting in ext not being included by default, so the release notes about that incompatibility will be made in that PR.

@ElvishJerricco Was this actually done?

I cannot find it in

* https://github.com/NixOS/nixpkgs/pull/435781/changes#diff-417feb28ebc7ab0109746fef515d6cccdcd5af5c7386e1ce0b186db9b8e5677b
* 
https://github.com/NixOS/nixpkgs/commit/5620d245adf03c58b74f803031ba2a85d204db31#diff-417feb28ebc7ab0109746fef515d6cccdcd5af5c7386e1ce0b186db9b8e5677b

I found this issue after all my Hetzner Cloud VM servers failed to come back from reboot after the upgrade to 26.05.

It would have great to have had it in the release notes.

Also, it seems that the actual release-notes wording added here

> The value `"auto"` still works as before

is actively misleading and contradicts what the commit messages says: I set it to `"auto"` as per those release notes, and got broken servers, which I wouldn't count as "works as before". What was meant by that wording?
