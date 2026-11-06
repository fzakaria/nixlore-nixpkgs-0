From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: miscellaneous bug fixes in virtiofsd runner script
Date: Fri, 06 Nov 2026 14:08:34 +0000
Message-ID: <583618.rc4493275980@nixpkgs.nixlore.dev>
In-Reply-To: <583618.patch.3e0defbc730f@nixpkgs.nixlore.dev>
References: <583618@nixpkgs.nixlore.dev> <583618.patch.3e0defbc730f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583618#discussion_r4493275980
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
> @@ -47,7 +46,7 @@ async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag
>                  await proc.communicate()
>          except ProcessLookupError:
>              pass
> -        except subprocess.TimeoutExpired:
> +        except TimeoutError:

Gargh, I missed that while porting it back from sync to async 🤦
