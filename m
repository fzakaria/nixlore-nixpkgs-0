From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/blueman: blueman-applet systemd unit fails with bad-setting
Date: Mon, 11 May 2026 20:47:14 +0000
Message-ID: <514705.c4425053717@nixpkgs.nixlore.dev>
In-Reply-To: <514705@nixpkgs.nixlore.dev>
References: <514705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514705#issuecomment-4425053717
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs' systemd unit override is wrong, i think? to override `ExecStart`, you'd need to set it to empty first. otherwise you are adding more commands to `ExecStart`.

> Unless Type= is oneshot, exactly one command must be given. When Type=oneshot is used, *this setting may be used multiple times to define multiple commands to execute. If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.*
