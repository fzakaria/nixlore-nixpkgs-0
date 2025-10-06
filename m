From: "WiiPlayer2" <WiiPlayer2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Mon, 06 Oct 2025 16:45:58 +0000
Message-ID: <431811.c3372779625@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3372779625
X-GitHub-Login: WiiPlayer2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce it on my machine, producing a coredump in the process.

Steps:
```bash
# commit 7df7ff7d8e00218376575f0acdcc5d66741351ee
nix develop .#dotnetCorePackages.dotnet_10.vmr

# ---

unpackPhase
cd dotnet-10.0.100-rc.1.25451.107
patchPhase
updateAutotoolsGnuConfigScriptsPhase
runHook preConfigure
echo "$configurePhase" | bash
```

[core.dotnet.1000.09aa2b6d0d1748609f9dcbc52901eb12.71615.1759773022000000.zst.gz](https://github.com/user-attachments/files/22727917/core.dotnet.1000.09aa2b6d0d1748609f9dcbc52901eb12.71615.1759773022000000.zst.gz)
