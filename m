From: "robcohen" <robcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrt: init at 2.21.75; fastflowlm: init at 0.9.34
Date: Fri, 03 Apr 2026 01:45:04 +0000
Message-ID: <494907.c4181345467@nixpkgs.nixlore.dev>
In-Reply-To: <494907@nixpkgs.nixlore.dev>
References: <494907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494907#issuecomment-4181345467
X-GitHub-Login: robcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I've been working on similar XRT/XDNA packaging for Ryzen AI NPUs. Happy to contribute if useful:

## License Fix
`xdna-driver` has `license = lib.licenses.unfree`, but it's Apache 2.0:
https://github.com/amd/xdna-driver/blob/main/LICENSE

Should be `lib.licenses.asl20`.

## NixOS Module
I have a working `hardware.amd-npu` module with udev rules and optional firmware handling:
https://github.com/robcohen/nixpkgs/commit/686a70ea7a4b

## Full Branch
https://github.com/robcohen/nixpkgs/tree/master

Tested on Strix Point with mainline `amdxdna` kernel driver. Let me know if you'd like me to adapt anything to fit your approach!
