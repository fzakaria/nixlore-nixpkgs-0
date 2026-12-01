From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/qemu-vm: port more tasks from start script into `run-qemu`
Date: Tue, 01 Dec 2026 01:50:31 +0000
Message-ID: <591759.rc4748135584@nixpkgs.nixlore.dev>
In-Reply-To: <591759.patch.4a99cdd38ca8@nixpkgs.nixlore.dev>
References: <591759@nixpkgs.nixlore.dev> <591759.patch.4a99cdd38ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591759#discussion_r4748135584
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
> @@ -0,0 +1,224 @@
> [...]
> +            "-n",
> +            "kern.hv_support",
> +            text=True,
> +            stdout=subprocess.PIPE,
> +            stderr=subprocess.DEVNULL,
> +        )
> +        exitcode = await proc.wait()
> +        if exitcode == 0 and await proc.stdout.read().strip() == "1":

```
error[unresolved-attribute]: Attribute `read` is not defined on `None` in union `StreamReader | None`
error[unresolved-attribute]: Object of type `CoroutineType[Any, Any, bytes]` has no attribute `strip`
```

Try:

```python
stdout, _ = await proc.communicate()
if proc.returncode == 0 and stdout.strip() == b"1":
    return
```
