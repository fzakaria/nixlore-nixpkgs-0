From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome,electron: Gets stuck on `Etc/Unknown` (UTC) if `systemd-timedated` sets `/etc/localtime`
Date: Thu, 02 Apr 2026 00:17:02 +0000
Message-ID: <499098.c4173715348@nixpkgs.nixlore.dev>
In-Reply-To: <499098@nixpkgs.nixlore.dev>
References: <499098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4173715348
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked some more into this. This is not a bug in `chromium` but rather an internal assumption in `icu` that is being tripped by one of our `systemd` patches in nixpkgs.

I hope I will be able to delegate some time tomorrow to open a PR against `staging` to fix this for good.

Those that are affected by this, specifically users of `services.tzupdate`, `services.automatic-timezoned` or just plain `timedatectl set-timezone`, should be able to temporarily work around this issue by setting

```nix
{
  systemd.services."systemd-timedated".environment.SYSTEMD_ETC_LOCALTIME = "/etc/localtime";
}
```

in their NixOS configuration.
