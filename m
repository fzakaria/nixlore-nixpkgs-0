From: "maquefel2" <maquefel2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sd-image: add roundUpImage option
Date: Fri, 26 Sep 2025 12:13:10 +0000
Message-ID: <446332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446332
X-GitHub-Login: maquefel2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add roundUpImage options to round up image size to nearest power of 2 if desired. This is usefull to provide image directly to QEMU via:

-drive if=sd,index=0,file=${sd}/sd-image/${config.image.baseName}.img,format=raw

Otherwise QEMU complains about image size:

qemu-system-riscv64: Invalid SD card size: 1.87 GiB SD card size has to be a power of 2, e.g. 2 GiB.
You can resize disk images with 'qemu-img resize <imagefile> <new-size>' (note that this will lose data if you make the image smaller than it currently is).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446332
base-commit: 231b94ff352a0037ce07b5cc6eff4bdf47a01dea
