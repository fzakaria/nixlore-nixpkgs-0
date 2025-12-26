From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit:The CDI files automatically generated under WSL will mount the files in the wrong place.
Date: Fri, 26 Dec 2025 22:43:57 +0000
Message-ID: <473545.c3693442271@nixpkgs.nixlore.dev>
In-Reply-To: <473545@nixpkgs.nixlore.dev>
References: <473545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473545#issuecomment-3693442271
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@inschrift-spruch-raum Thank you for the follow up. Okay, I understand that you are referring to the binaries only such as `nvidia-smi`. This is because you have:

```nix
hardware.nvidia-container-toolkit.mount-nvidia-executables = false;
```

If you set:

```nix
hardware.nvidia-container-toolkit.mount-nvidia-executables = true;
```

You will have those binaries at `/usr/bin` as you expect.

Reference: https://github.com/NixOS/nixpkgs/blob/64ffae0a8f880cb1141c2f5f379c4b16a84349d5/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix#L251-L272
