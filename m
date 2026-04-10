From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ssh-generator
Date: Fri, 10 Apr 2026 11:38:37 +0000
Message-ID: <506755.c4223483548@nixpkgs.nixlore.dev>
In-Reply-To: <506755@nixpkgs.nixlore.dev>
References: <506755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506755#issuecomment-4223483548
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The proposed dropin will not fix the file.
> 
> I don't see why it shouldn't. That's [how we fixup all other units created by generators](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L781). You probably need to unset the previous value of ExecStart*= like in the following example.
> 
> ```nix
> systemd.sockets.sshd-vsock = {
>   overrideStrategy = "asDropin";
>   serviceConfig.ExecStartPost = [
>      "" # to unset previous value
>      "${config.systemd.package}/lib/systemd/systemd-ssh-issue --make-vsock"
>   ];
> };
> ```
> 
> This is just a snippet to show how to fix the problem. It won't fully fix this by itself. You will have to add the required details yourself.

Fixing the service is quite intransparent, since you have to override the wrong path in `ExecStopPre` and `ExecStopPre` (which is not very obvious). Isn't it cleaner and more transparent to just fix the hardcoded path in systemd? With a patched path, things work as intended out of the box.
