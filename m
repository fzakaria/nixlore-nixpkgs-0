From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: only link initrd when enabled
Date: Tue, 19 May 2026 08:13:23 +0000
Message-ID: <517546.c4485737933@nixpkgs.nixlore.dev>
In-Reply-To: <517546@nixpkgs.nixlore.dev>
References: <517546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517546#issuecomment-4485737933
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, I’m currently working on https://github.com/Cryolitia/nixos-riscv/blob/master/duos.nix.

Due to some board-specific quirks, I have disabled the initrd and let the kernel mount the root filesystem directly. Before this change,

```nix
initrdPath = "${config.system.build.initialRamdisk}/" + "${config.system.boot.loader.initrdFile}";
```

would fail while building the SD card image, because those values are not set by default when initrd is disabled. With this change, the image build can proceed further.

I agree that we should clarify the semantics of these options further. In particular, we probably need to distinguish “no initrd at all” from “an initrd provided by an external stage-1 implementation”. I’m happy to agree to adjust the condition here once we have a clearer model for that.
