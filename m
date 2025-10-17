From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everest{,-bin}: init at 5806 (work around nixpkgs-update bot)
Date: Fri, 17 Oct 2025 19:57:52 +0000
Message-ID: <452674.c3416915088@nixpkgs.nixlore.dev>
In-Reply-To: <452674@nixpkgs.nixlore.dev>
References: <452674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452674#issuecomment-3416915088
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I am thinking about "Celeste mod loader (don't install; use celestegame instead)".

I found that currently in nixpkgs there is a build failure:
```
/build/source/NETCoreifier/NETCoreifier.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.20) [/build/source/Everest.sln]
/build/source/NETCoreifier/NETCoreifier.csproj : error NU1102:   - Found 7 version(s) in _nix [ Nearest version: 9.0.9 ] [/build/source/Everest.sln]
...
```
I have to update deps.json:
```diff
54,55c54,55
<     "version": "8.0.19",
<     "hash": "sha256-QySX2bih1UvwmLcn9cy1j+RuvZZwbcFKggL5Y/WcTnw="
---
>     "version": "8.0.20",
>     "hash": "sha256-A6300qL9iP7iuY4wF9QkmOcuvoJFB0H64BAM5oGZF/4="
84,85c84,85
<     "version": "8.0.19",
<     "hash": "sha256-u50rdLuoADSDCthx2Fg+AnT192TalHhFrzFCfMgmTn4="
---
>     "version": "8.0.20",
>     "hash": "sha256-rToqTSs66gvIi2I69+0/qjhKAXk5/rRQUh0KetP3ZxE="
169,170c169,170
<     "version": "8.0.19",
<     "hash": "sha256-a9t/bX+WIKOu9q2R52b/hPGwOpkAgpYuP42SW2QXTak="
---
>     "version": "8.0.20",
>     "hash": "sha256-NlwDtSJmxP+9oIqWEMKU12o96g9TzQAEt//votxI2PU="
199,200c199,200
<     "version": "8.0.19",
<     "hash": "sha256-4ymel0R1c0HrX0plAWubJPzev52y0Fsx1esyQ1R7bXc="
---
>     "version": "8.0.20",
>     "hash": "sha256-1YXXJaiMZOIbLduuWyFGSWt6hOxKa3URNsPDfiMrnDM="
229,230c229,230
<     "version": "8.0.19",
<     "hash": "sha256-Ou51zUFTPESAAzP/z0+sLDAAXC54+oDlESBBT12M2lM="
---
>     "version": "8.0.20",
>     "hash": "sha256-BkV2ZjBpQvLhijWFSwWDpr5m2ffNlCtYJA5TUTro6no="
```
Also the same error happens when trying to run the fetch deps script in the update script. I have to first clear the contents of deps.json before building and running the fetch deps script.

Why is this needed? Should this be considered a bug of nixpkgs? CC @NixOS/Dotnet.
