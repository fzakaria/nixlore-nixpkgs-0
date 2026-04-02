From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: keyutils (fixes #505869)
Date: Thu, 02 Apr 2026 20:40:45 +0000
Message-ID: <505874.c4180364767@nixpkgs.nixlore.dev>
In-Reply-To: <505874@nixpkgs.nixlore.dev>
References: <505874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505874#issuecomment-4180364767
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe that line of code is misleading, if you look into https://github.com/Foxboron/ssh-tpm-agent/tree/e8cd6307ad832c37dc613942cc7298e43694348e/internal/keyring, it's doing syscalls directly, not using the keyctl cli.
> 
> Not an expert in this field. But if you look at the [manpage](https://man7.org/linux/man-pages/man7/keyutils.7.html) of keyutils:
> 
> ```
>        The kernel has the ability to upcall to userspace to fabricate new
>        keys.  This can be triggered by request_key(), but userspace is
>        better off using add_key() instead if it possibly can.
> ```
> 
> and in kernel [doc](https://docs.kernel.org/security/keys/request-key.html):
> 
> ```
> A request proceeds in the following manner:
> 
> 1. Process A calls request_key() [the userspace syscall calls the kernel interface].
> 
> ...
> 
> 4. request_key() then forks and executes /sbin/request-key with a new session keyring that contains a link to auth key V.
> ```
> 
> So the kernel may call back to the userspace utility when executing the system call.

Yes, but the request-key helper does not come from PATH, See `pkgs/os-specific/linux/kernel/request-key-helper.patch`
