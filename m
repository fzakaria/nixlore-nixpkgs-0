From: "jonseppanen" <jonseppanen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 6.18.3: MT7925 WiFi driver missing (regression from 6.18.2)
Date: Sat, 28 Feb 2026 05:18:33 +0000
Message-ID: <477924.c3976416581@nixpkgs.nixlore.dev>
In-Reply-To: <477924@nixpkgs.nixlore.dev>
References: <477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477924#issuecomment-3976416581
X-GitHub-Login: jonseppanen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching kernel with the driver explicitly solves the above issues, but also means any kernel update will cause a full kernel compile. Bit of a PITA but gets me out of trouble until this is fixed properly:

```
      boot.kernelPatches = [
        {
          name = "enable-mt7925e";
          patch = null;
          structuredExtraConfig = with lib.kernel; {
            MT7925E = module;
          };
        }
      ];
```
