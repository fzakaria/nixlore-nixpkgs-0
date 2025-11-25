From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: add image.repart.imageSize for --size
Date: Tue, 25 Nov 2025 23:43:27 +0000
Message-ID: <463697.c3578064523@nixpkgs.nixlore.dev>
In-Reply-To: <463697@nixpkgs.nixlore.dev>
References: <463697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463697#issuecomment-3578064523
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I can see the argument about keeping the API clean here. Changed to just adding image.repart.diskSize

My original idea was to keep it consistent with almost(?) all other image builders as the currently exist in nixpkgs. But let's not add to the pile here.

> I think in the normal case you want to build a minimal repart image and then wrap it into a writable qcow image. I've not yet encountered a use case for a larger than necessary raw image.

For virtualisation: yes. Ironically my motivation here came from building images for "bare metal" appliances, where users flash them to USB mass storage and might edit/add files before first boot on the target machine.

I also think it doesn't really hurt and eases downstream customization if we don't hard-code upstream flags such as `--size` here.
