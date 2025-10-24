From: "tylergets" <tylergets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Fri, 24 Oct 2025 20:11:57 +0000
Message-ID: <449939.c3444754287@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3444754287
X-GitHub-Login: tylergets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im experiencing this as well, dropping down to 6.16 resolves it for me. 

I was using grub, but as an effort to debug I switched to systemd-boot and had the same issue. I tried to debug the bootloadering with `boot.debug1` but couldnt get my keyboard input accepted. debug1devices was after the point where the system would hang.

My current intuition is that it has to do with udev, as adding this was the only thing producing messages when I turned on kernel debugging with `boot.consoleLogLevel = 7`

wish I had more, but this is a tough one to debug.

im not using tpm as far as I know, my root partion is brtfs.
