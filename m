From: "josefbachmann" <josefbachmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 22:16:24 +0000
Message-ID: <575192.c6327754460@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6327754460
X-GitHub-Login: josefbachmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: sorry, nevermind, i did not see https://github.com/NixOS/nixpkgs/pull/576504/commits
much appreciated @MatthewCroughan 

---

`ryzen-smu` (`linuxPackages.ryzen-smu`) is affected as well:

```
kernel version is 7.3.0
cat: kernel/drivers/ryzen_smu/ryzen_smu.ko.cer: No such file or directory
```

Pulled in via `boot.extraModulePackages = [ config.boot.kernelPackages.ryzen-smu ];`, nixpkgs `02c087f` (2026-10-20), kernel 7.3.

Should this be tracked here, or would you prefer a separate issue for the package?
