From: "AL-33" <AL-33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Thu, 26 Mar 2026 16:22:45 +0000
Message-ID: <501979.c4136370334@nixpkgs.nixlore.dev>
In-Reply-To: <501979@nixpkgs.nixlore.dev>
References: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979#issuecomment-4136370334
X-GitHub-Login: AL-33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting this kind of error: 
```
Cargo.toml error: source `original-source-git-7` defines source
  https://github.com/pop-os/dbus-settings-bindings,
  but that source is already defined by `original-source-git-5`
note: Sources are not allowed to be defined multiple times.
```
when running `sudo nixos-rebuild boot --upgrade` for the past three days.
It was failing to build 'cosmic-settings-daemon' due to 'dbus-setting-bindings'.

**Today, the problem has disappeared**, and I was able to update without any
issues.
