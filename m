From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tlp-pd: init at 1.9.0
Date: Thu, 01 Jan 2026 14:31:00 +0000
Message-ID: <475894.c3703777302@nixpkgs.nixlore.dev>
In-Reply-To: <475894@nixpkgs.nixlore.dev>
References: <475894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475894#issuecomment-3703777302
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the functionality with the following commands:

```bash
$ busctl get-property net.hadess.PowerProfiles /net/hadess/PowerProfiles net.hadess.PowerProfiles ActiveProfile
s "performance"
$ sudo busctl set-property net.hadess.PowerProfiles /net/hadess/PowerProfiles net.hadess.PowerProfiles ActiveProfile s "balanced"
$ busctl get-property net.hadess.PowerProfiles /net/hadess/PowerProfiles net.hadess.PowerProfiles ActiveProfile
s "balanced"
$ sudo busctl set-property net.hadess.PowerProfiles /net/hadess/PowerProfiles net.hadess.PowerProfiles ActiveProfile s "performance"
$ busctl get-property net.hadess.PowerProfiles /net/hadess/PowerProfiles net.hadess.PowerProfiles ActiveProfile
s "performance"
$ busctl get-property net.hadess.PowerProfiles /net/hadess/PowerProfiles net.hadess.PowerProfiles Profiles
aa{sv} 3 3 "Profile" s "performance" "CpuDriver" s "tlp" "PlatformDriver" s "tlp" 3 "Profile" s "balanced" "CpuDriver" s "tlp" "PlatformDriver" s "tlp" 3 "Profile" s "power-saver" "CpuDriver" s "tlp" "PlatformDriver" s "tlp"
```
LGTM
